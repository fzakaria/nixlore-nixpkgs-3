From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnghttp2: 1.24.0 -> 1.28.0
Date: Sat, 25 Nov 2017 20:38:09 +0000
Message-ID: <32040.patch.14fd0891fab3@nixpkgs.nixlore.dev>
In-Reply-To: <32040@nixpkgs.nixlore.dev>
References: <32040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32040/commits/14fd0891fab306dcc0c0a704f477befd729234a8
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/torrent/transmission.nix |  2 +-
 .../libraries/libnghttp2/default.nix          | 47 +++++++++++++++++
 .../libnghttp2/libonly-Makefile.patch         | 22 ++++++++
 .../development/libraries/nghttp2/default.nix | 50 -------------------
 pkgs/servers/http/apache-httpd/2.4.nix        |  6 +--
 pkgs/tools/networking/curl/default.nix        |  6 +--
 pkgs/tools/networking/envoy/default.nix       | 10 ++--
 pkgs/top-level/all-packages.nix               |  7 +--
 8 files changed, 83 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/development/libraries/libnghttp2/default.nix
 create mode 100644 pkgs/development/libraries/libnghttp2/libonly-Makefile.patch
 delete mode 100644 pkgs/development/libraries/nghttp2/default.nix

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index dd6b585b7e23..6a4483b9793b 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -131,7 +131,7 @@ in
           ${getLib pkgs.xz}/lib/liblzma*.so*               mr,
           ${getLib pkgs.libgcrypt}/lib/libgcrypt*.so*      mr,
           ${getLib pkgs.libgpgerror}/lib/libgpg-error*.so* mr,
-          ${getLib pkgs.nghttp2}/lib/libnghttp2*.so*       mr,
+          ${getLib pkgs.libnghttp2}/lib/libnghttp2*.so*    mr,
           ${getLib pkgs.c-ares}/lib/libcares*.so*          mr,
           ${getLib pkgs.libcap}/lib/libcap*.so*            mr,
           ${getLib pkgs.attr}/lib/libattr*.so*             mr,
diff --git a/pkgs/development/libraries/libnghttp2/default.nix b/pkgs/development/libraries/libnghttp2/default.nix
new file mode 100644
index 000000000000..c1b0aafe602e
--- /dev/null
+++ b/pkgs/development/libraries/libnghttp2/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchurlBoot, pkgconfig, autoreconfHook, cunit }:
+
+# INFO: fetchurl depends on curl which depends on this library
+
+stdenv.mkDerivation rec {
+  name = "libnghttp2-${version}";
+  version = "1.28.0";
+
+  # Don't use fetchFromGitHub or fetchurl since this needs a bootstrap curl
+  src = fetchurlBoot {
+    url = "https://github.com/nghttp2/nghttp2/releases/download/v${version}/nghttp2-${version}.tar.xz";
+    sha256 = "13gxk72manbmaaf3mahvihfw71zas1m7z8j2bs9s7v2dc403yv0d";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  # https://nghttp2.org/documentation/package_README.html#requirements
+  nativeBuildInputs = [ autoreconfHook cunit pkgconfig ];
+
+  # adaptation of https://svnweb.freebsd.org/ports/head/www/libnghttp2/files/patch-Makefile.am
+  patches = [ ./libonly-Makefile.patch ];
+
+  configureFlags = [
+    "--enable-lib-only"
+    "--disable-examples"
+    "--disable-python-bindings"
+    "--disable-asio-lib"
+    "--disable-hpack-tools"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;  # requires CUnit
+
+  meta = with stdenv.lib; {
+    homepage = https://nghttp2.org/;
+    description = "A C implementation of the HyperText Transfer Protocol version 2";
+    longDescription = ''
+      HTTP/2 C Library and Tools.
+
+      NOTE: this is only the C library and development files. The tools are available in the "nghttp2" package.
+    '';
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ c0bw3b wkennington ];
+  };
+}
diff --git a/pkgs/development/libraries/libnghttp2/libonly-Makefile.patch b/pkgs/development/libraries/libnghttp2/libonly-Makefile.patch
new file mode 100644
index 000000000000..d02089eb2878
--- /dev/null
+++ b/pkgs/development/libraries/libnghttp2/libonly-Makefile.patch
@@ -0,0 +1,22 @@
+diff -Naur a/Makefile.am b/Makefile.am
+--- a/Makefile.am	2017-10-29 15:23:30.464563326 +0000
++++ b/Makefile.am	2017-10-29 15:25:57.701496461 +0000
+@@ -20,8 +20,7 @@
+ # LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
+ # OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
+ # WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
+-SUBDIRS = lib third-party src examples python tests integration-tests \
+-	doc contrib script
++SUBDIRS = lib tests
+ 
+ # Now with python setuptools, make uninstall will leave many files we
+ # cannot easily remove (e.g., easy-install.pth).  Disable it for
+@@ -30,7 +29,7 @@
+ 
+ ACLOCAL_AMFLAGS = -I m4
+ 
+-dist_doc_DATA = README.rst
++dist_doc_DATA =
+ 
+ EXTRA_DIST = nghttpx.conf.sample proxy.pac.sample android-config android-make \
+ 	Dockerfile.android \
diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
deleted file mode 100644
index d534cd59bd83..000000000000
--- a/pkgs/development/libraries/nghttp2/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ stdenv, fetchurl, pkgconfig
-
-# Optional Dependencies
-, openssl ? null, libev ? null, zlib ? null, c-ares ? null
-, enableHpack ? false, jansson ? null
-, enableAsioLib ? false, boost ? null
-, enableGetAssets ? false, libxml2 ? null
-, enableJemalloc ? false, jemalloc ? null
-}:
-
-assert enableHpack -> jansson != null;
-assert enableAsioLib -> boost != null;
-assert enableGetAssets -> libxml2 != null;
-assert enableJemalloc -> jemalloc != null;
-
-let inherit (stdenv.lib) optional; in
-
-stdenv.mkDerivation rec {
-  name = "nghttp2-${version}";
-  version = "1.24.0";
-
-  src = fetchurl {
-    url = "https://github.com/nghttp2/nghttp2/releases/download/v${version}/nghttp2-${version}.tar.bz2";
-    sha256 = "18ys6p39yvm9wjjzhhlw35c9m8f5gf4dk9jbshibj19q4js1pnv9";
-  };
-
-  outputs = [ "bin" "out" "dev" "lib" ];
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ openssl libev zlib c-ares ]
-    ++ optional enableHpack jansson
-    ++ optional enableAsioLib boost
-    ++ optional enableGetAssets libxml2
-    ++ optional enableJemalloc jemalloc;
-
-  enableParallelBuilding = true;
-
-  configureFlags = [ "--with-spdylay=no" "--disable-examples" "--disable-python-bindings" "--enable-app" ]
-    ++ optional enableAsioLib "--enable-asio-lib --with-boost-libdir=${boost}/lib";
-
-  #doCheck = true;  # requires CUnit ; currently failing at test_util_localtime_date in util_test.cc
-
-  meta = with stdenv.lib; {
-    homepage = https://nghttp2.org/;
-    description = "A C implementation of HTTP/2";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ wkennington ];
-  };
-}
diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 25097a31416d..f293beb00fa2 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, perl, zlib, apr, aprutil, pcre, libiconv
 , proxySupport ? true
 , sslSupport ? true, openssl
-, http2Support ? true, nghttp2
+, http2Support ? true, libnghttp2
 , ldapSupport ? true, openldap
 , libxml2Support ? true, libxml2
 , luaSupport ? false, lua5
@@ -13,7 +13,7 @@ in
 
 assert sslSupport -> aprutil.sslSupport && openssl != null;
 assert ldapSupport -> aprutil.ldapSupport && openldap != null;
-assert http2Support -> nghttp2 != null;
+assert http2Support -> libnghttp2 != null;
 
 stdenv.mkDerivation rec {
   version = "2.4.29";
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     optional sslSupport openssl ++
     optional ldapSupport openldap ++    # there is no --with-ldap flag
     optional libxml2Support libxml2 ++
-    optional http2Support nghttp2 ++
+    optional http2Support libnghttp2 ++
     optional stdenv.isDarwin libiconv;
 
   prePatch = ''
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index d67b34371fe2..9f11886dce70 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, perl
-, http2Support ? true, nghttp2
+, http2Support ? true, libnghttp2
 , idnSupport ? false, libidn ? null
 , ldapSupport ? false, openldap ? null
 , zlibSupport ? false, zlib ? null
@@ -10,7 +10,7 @@
 , c-aresSupport ? false, c-ares ? null
 }:
 
-assert http2Support -> nghttp2 != null;
+assert http2Support -> libnghttp2 != null;
 assert idnSupport -> libidn != null;
 assert ldapSupport -> openldap != null;
 assert zlibSupport -> zlib != null;
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   # "-lz -lssl", which aren't necessary direct build inputs of
   # applications that use Curl.
   propagatedBuildInputs = with stdenv.lib;
-    optional http2Support nghttp2 ++
+    optional http2Support libnghttp2 ++
     optional idnSupport libidn ++
     optional ldapSupport openldap ++
     optional zlibSupport zlib ++
diff --git a/pkgs/tools/networking/envoy/default.nix b/pkgs/tools/networking/envoy/default.nix
index 83af542b8ad4..2623ebc7edc7 100644
--- a/pkgs/tools/networking/envoy/default.nix
+++ b/pkgs/tools/networking/envoy/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchFromGitHub, pkgconfig, bazel, c-ares, backward-cpp
 , libevent, gtest, gperftools, http-parser, lightstep-tracer-cpp
-, nghttp2, protobuf, tclap, rapidjson, spdlog, boringssl, buildEnv
+, libnghttp2, protobuf, tclap, rapidjson, spdlog, boringssl, buildEnv
 }:
 
 let
@@ -77,8 +77,8 @@ let
       deps = ''[":protobuf"]'';
     };
 
-    nghttp2 = {
-      pkg = nghttp2;
+    libnghttp2 = {
+      pkg = libnghttp2;
       srcs = ''["lib/libnghttp2.so"]'';
       hdrs = ''glob(["include/nghttp2/**/*.h"])'';
       includes = ''["include"]'';
@@ -154,7 +154,7 @@ let
     )
     '';
 
-  workspaceFile = 
+  workspaceFile =
     ''
     workspace(name = "nix")
 
@@ -200,7 +200,7 @@ let
     gperftools
     http-parser
     lightstep-tracer-cpp
-    nghttp2
+    libnghttp2
     protobuf
     tclap
     rapidjson
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d323b48013f..ceaa170dd026 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,6 +9505,8 @@ with pkgs;
 
   libnftnl = callPackage ../development/libraries/libnftnl { };
 
+  libnghttp2 = callPackage ../development/libraries/libnghttp2 { };
+
   libnih = callPackage ../development/libraries/libnih { };
 
   libnova = callPackage ../development/libraries/libnova { };
@@ -10033,11 +10035,6 @@ with pkgs;
 
   newt = callPackage ../development/libraries/newt { };
 
-  nghttp2 = callPackage ../development/libraries/nghttp2 {
-    fetchurl = fetchurlBoot;
-  };
-  libnghttp2 = nghttp2.lib;
-
   nix-plugins = callPackage ../development/libraries/nix-plugins {};
 
   nlohmann_json = callPackage ../development/libraries/nlohmann_json { };
