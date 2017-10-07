From: "Frank Doepper" <woffs@woffs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] biboumi: remove external buildtime dep
Date: Sat, 07 Oct 2017 14:49:46 +0000
Message-ID: <30193.patch.a6bd6145c518@nixpkgs.nixlore.dev>
In-Reply-To: <30193@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193/commits/a6bd6145c518e112d70fe4d3be8cd85cec687309
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fetch catch.hpp in a reproducible way
- add maintainer
- enable tests
- remove git dep
- enable parallel building
- add pandoc dep for man page
- nitpicks
---
 pkgs/servers/xmpp/biboumi/catch.patch | 30 +++++++++++++++++++++++++++
 pkgs/servers/xmpp/biboumi/default.nix | 22 ++++++++++++++++----
 2 files changed, 48 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/servers/xmpp/biboumi/catch.patch

diff --git a/pkgs/servers/xmpp/biboumi/catch.patch b/pkgs/servers/xmpp/biboumi/catch.patch
new file mode 100644
index 000000000000..05cf534ecfef
--- /dev/null
+++ b/pkgs/servers/xmpp/biboumi/catch.patch
@@ -0,0 +1,30 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -273,27 +273,6 @@ foreach(file ${source_all})
+ endforeach()
+ 
+ #
+-## Add a rule to download the catch unit test framework
+-#
+-include(ExternalProject)
+-ExternalProject_Add(catch
+-  GIT_REPOSITORY "https://lab.louiz.org/louiz/Catch.git"
+-  PREFIX "external"
+-  UPDATE_COMMAND ""
+-  CONFIGURE_COMMAND ""
+-  BUILD_COMMAND ""
+-  INSTALL_COMMAND ""
+-  )
+-set_target_properties(catch PROPERTIES EXCLUDE_FROM_ALL TRUE)
+-ExternalProject_Get_Property(catch SOURCE_DIR)
+-if(NOT EXISTS ${CMAKE_SOURCE_DIR}/tests/catch.hpp)
+-  target_include_directories(test_suite
+-    PUBLIC "${SOURCE_DIR}/include/"
+-    )
+-  add_dependencies(test_suite catch)
+-endif()
+-
+-#
+ ## Add some custom rules to launch the tests
+ #
+ add_custom_target(check COMMAND "test_suite"
diff --git a/pkgs/servers/xmpp/biboumi/default.nix b/pkgs/servers/xmpp/biboumi/default.nix
index 45d582492943..e5bfc1d158d8 100644
--- a/pkgs/servers/xmpp/biboumi/default.nix
+++ b/pkgs/servers/xmpp/biboumi/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, cmake, libuuid, expat, sqlite, git, libidn,
-  libiconv, botan2, systemd, pkgconfig, udns } :
+{ stdenv, fetchurl, fetchgit, cmake, libuuid, expat, sqlite, libidn,
+  libiconv, botan2, systemd, pkgconfig, udns, pandoc } :
 
 stdenv.mkDerivation rec {
   name = "biboumi-${version}";
@@ -10,20 +10,34 @@ stdenv.mkDerivation rec {
     sha256 = "1la1n502v2wyfm0vl8v4m0hbigkkjchi21446n9mb203fz1cvr77";
   };
 
-  buildInputs = [ cmake libuuid expat sqlite git libiconv libidn botan2
-    systemd pkgconfig udns ];
+  louiz_catch = fetchgit {
+    url = https://lab.louiz.org/louiz/Catch.git;
+    rev = "35f510545d55a831372d3113747bf1314ff4f2ef";
+    sha256 = "1l5b32sgr9zc2hlfr445hwwxv18sh3cn5q1xmvf588z6jyf88g2g";
+  };
+
+  patches = [ ./catch.patch ];
+
+  nativeBuildInputs = [ cmake pkgconfig pandoc ];
+  buildInputs = [ libuuid expat sqlite libiconv libidn botan2 systemd
+    udns ];
 
   preConfigure = ''
     grep -lr /etc/biboumi . | while read f
     do
       substituteInPlace $f --replace /etc/biboumi $out/etc/biboumi
     done
+    cp $louiz_catch/single_include/catch.hpp tests/
   '';
 
+  enableParallelBuilding = true;
+  doCheck = true;
+
   meta = with stdenv.lib; {
     description = "Modern XMPP IRC gateway";
     platforms = platforms.unix;
     homepage = https://lab.louiz.org/louiz/biboumi;
     license = licenses.zlib;
+    maintainers = [ maintainers.woffs ];
   };
 }
