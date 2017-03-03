From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Libsystem: implement 99ed13680 for i386
Date: Fri, 03 Mar 2017 05:40:34 +0000
Message-ID: <23432.patch.63399341de7c@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432/commits/63399341de7caa7d98cb88d528f68fe321c32b78
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git show 99ed13680903033068fd02f49f7c7ff95df7a5e3 \
  | sed 's/system_\(c\|kernel\)_symbols/system_\1_symbols_i386/g' \
  | patch -p1 -F3

Original commit message:
darwin.Libsystem: fix build on 10.13.2
---
 .../apple-source-releases/Libsystem/system_kernel_symbols_i386   | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
index f82d8b4935a3..dcff3475ba7f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
@@ -488,7 +488,6 @@ _host_statistics
 _host_statistics64
 _host_swap_exception_ports
 _host_virtual_physical_table_info
-_host_zone_info
 _i386_get_ldt
 _i386_set_ldt
 _important_boost_assertion_token
