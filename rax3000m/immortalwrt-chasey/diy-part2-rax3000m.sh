#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#


# luci-app-oxidns 是单包仓库（Makefile 在根目录），不能当 feed，直接 clone 进 package/
rm -rf package/luci-app-oxidns
git clone --depth=1 https://github.com/svenshi/luci-app-oxidns.git package/luci-app-oxidns

# 把仓库自带的 oxidns 包加进构建（只装二进制 + WebUI + 上游默认 config）
REPO_ROOT="${GITHUB_WORKSPACE:-$(pwd)/..}"
rm -rf package/oxidns
cp -r "$REPO_ROOT/oxidns" package/oxidns

# Modify NTP Server
sed -i "s/0.openwrt.pool.ntp.org/ntp.aliyun.com/g" package/base-files/files/bin/config_generate
sed -i "s/1.openwrt.pool.ntp.org/cn.ntp.org.cn/g" package/base-files/files/bin/config_generate
sed -i "s/2.openwrt.pool.ntp.org/cn.pool.ntp.org/g" package/base-files/files/bin/config_generate
