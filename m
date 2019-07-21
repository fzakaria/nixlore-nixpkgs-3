From: "Tim Otten" <totten@civicrm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mysql80: 8.0.16 => 8.0.17
Date: Sun, 21 Jul 2019 12:32:13 +0000
Message-ID: <65221.patch.585da7881ebe@nixpkgs.nixlore.dev>
In-Reply-To: <65221@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221/commits/585da7881ebe525ef1b6770f3ff093abc4683d05
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: "MySQL Router" is a distinct component. Building it fails on macOS 10.12.6 with an error (below); hence, it is skipped.

```
[ 98%] Building CXX object router/src/plugin_info/src/CMakeFiles/mysqlrouter_plugin_info.dir/library_file.cc.o
[ 98%] Building CXX object router/src/plugin_info/src/CMakeFiles/mysqlrouter_plugin_info.dir/main.cc.o
[ 98%] Building CXX object router/src/plugin_info/src/CMakeFiles/mysqlrouter_plugin_info.dir/plugin_info_app.cc.o
[ 98%] Building CXX object router/src/plugin_info/src/CMakeFiles/mysqlrouter_plugin_info.dir/plugin.cc.o
[ 98%] Linking CXX executable ../../../../runtime_output_directory/mysqlrouter_plugin_info
[ 98%] Built target mysqlrouter_plugin_info
Scanning dependencies of target rest_api_lib
[ 98%] Building CXX object router/src/rest_api/src/CMakeFiles/rest_api_lib.dir/rest_api_utils.cc.o
[ 98%] Linking CXX static library librest_api_lib.a
[ 98%] Built target rest_api_lib
Scanning dependencies of target rest_api
[ 98%] Building CXX object router/src/rest_api/src/CMakeFiles/rest_api.dir/rest_api_component.cc.o
In file included from /tmp/nix-build-mysql-8.0.17.drv-0/mysql-8.0.17/router/src/rest_api/src/rest_api_component.cc:30:
/tmp/nix-build-mysql-8.0.17.drv-0/mysql-8.0.17/router/src/rest_api/src/rest_api_plugin.h:90:8: error: 'shared_timed_mutex' is unavailable: introduced in macOS 10.12
  std::shared_timed_mutex rest_api_handler_mutex_;
       ^
/nix/store/3r156gjbpig7xav3crnhffn3msnqmak7-libc++-7.1.0/include/c++/v1/shared_mutex:204:58: note: 'shared_timed_mutex' has been explicitly marked unavailable here
class _LIBCPP_TYPE_VIS _LIBCPP_AVAILABILITY_SHARED_MUTEX shared_timed_mutex
                                                         ^
1 error generated.
make[2]: *** [router/src/rest_api/src/CMakeFiles/rest_api.dir/build.make:63: router/src/rest_api/src/CMakeFiles/rest_api.dir/rest_api_component.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:10908: router/src/rest_api/src/CMakeFiles/rest_api.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/19c1b8qn0x8fnsa64y4k19r169ifv1b7-mysql-8.0.17.drv' failed with exit code 2
error: build of '/nix/store/19c1b8qn0x8fnsa64y4k19r169ifv1b7-mysql-8.0.17.drv' failed
```

Would skipping it be a regression?  I don't think so: `mysqlrouter` was not
part of `mysql57`, and `mysql80` has not been previously published via
nixpkgs.
---
 pkgs/servers/sql/mysql/8.0.x.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index 0a64c00c224c..492b8823f357 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -8,11 +8,11 @@
 let
 self = stdenv.mkDerivation rec {
   pname = "mysql";
-  version = "8.0.16";
+  version = "8.0.17";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/MySQL-8.0/${pname}-${version}.tar.gz";
-    sha256 = "1spa6lkvgww4si0yjs0w4cpyr99gmmvvidsp53gbp2yw42cyi7wd";
+    sha256 = "1mjrlxn8vigi69r0r674j2dibdnkaar01ji5965gsyx7k60z7qy6";
   };
 
   patches = [
@@ -45,6 +45,7 @@ self = stdenv.mkDerivation rec {
     "-DWITH_ARCHIVE_STORAGE_ENGINE=yes"
     "-DWITH_BLACKHOLE_STORAGE_ENGINE=yes"
     "-DWITH_FEDERATED_STORAGE_ENGINE=yes"
+    "-DWITH_ROUTER=no" ## mysqlrouter is new addition in 8.0 source-tree, but it currently fails to build on Darwin (tested: macOS 10.12.6 + mysql 8.0.17)
     "-DHAVE_IPV6=yes"
     "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
     "-DMYSQL_DATADIR=/var/lib/mysql"
@@ -65,7 +66,7 @@ self = stdenv.mkDerivation rec {
   NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
 
   prePatch = ''
-    sed -i -e "s|/usr/bin/libtool|libtool|" cmake/merge_archives.cmake.in
+    sed -i -e "s|/usr/bin/libtool|libtool|" cmake/libutils.cmake
   '';
   postInstall = ''
     moveToOutput "lib/*.a" $static
