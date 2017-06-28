From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ndn-cxx: 0.5.1 -> 0.6.6
Date: Wed, 28 Jun 2017 07:17:12 +0000
Message-ID: <26923.patch.ae2cd4bdc472@nixpkgs.nixlore.dev>
In-Reply-To: <26923@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923/commits/ae2cd4bdc472b1473413c9efacaaf394e6b840b0
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also bump nfd, ndn-tools, repo-ng, as they all seem very tied-together
in terms of versioning.
---
 .../development/libraries/ndn-cxx/default.nix | 11 ++++---
 pkgs/servers/named-data/nfd/default.nix       | 28 +++++++-----------
 .../named-data/ndn-tools/default.nix          | 27 ++++++-----------
 .../networking/named-data/repo-ng/default.nix | 29 +++++++------------
 4 files changed, 36 insertions(+), 59 deletions(-)

diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
index e26bd5445cde..3fe04514abe1 100644
--- a/pkgs/development/libraries/ndn-cxx/default.nix
+++ b/pkgs/development/libraries/ndn-cxx/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, openssl, doxygen
 , boost, sqlite, pkgconfig, python, pythonPackages, wafHook }:
 let
-  version = "0.6.3";
+  version = "0.6.6";
 in
 stdenv.mkDerivation {
   pname = "ndn-cxx";
@@ -9,8 +9,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "named-data";
     repo = "ndn-cxx";
-    rev = "a3bf4319ed483a4a6fe2c96b79ec4491d7217f00";
-    sha256 = "076jhrjigisqz5n8dgxwd5fhimg69zhm834m7w9yvf9afgzrr50h";
+    rev = "ndn-cxx-${version}";
+    sha256 = "06q4bsl63bn5h9csdyz883qpak67511w5d7xl3z5364pmjfwvji2";
   };
 
   nativeBuildInputs = [ pkgconfig wafHook ];
@@ -19,9 +19,12 @@ stdenv.mkDerivation {
     "--with-openssl=${openssl.dev}"
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
+    # Building the tests is disabled by default, since we don't run the tests
+    # later and building them adds ~14min to build time. ~ C.
+    # "--with-tests"
   ];
 
-  # To do battle with the tests, add --with-tests to the configure above. ~ C.
+  # Upstream's tests don't all pass!
   doCheck = false;
   checkPhase = ''
     LD_LIBRARY_PATH=build/ build/unit-tests
diff --git a/pkgs/servers/named-data/nfd/default.nix b/pkgs/servers/named-data/nfd/default.nix
index e7350b5f2b12..4d9f5e571e9f 100644
--- a/pkgs/servers/named-data/nfd/default.nix
+++ b/pkgs/servers/named-data/nfd/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, fetchFromGitHub, doxygen, boost, pkgconfig, python, pythonPackages,
+{ stdenv, fetchFromGitHub, wafHook, doxygen, boost, pkgconfig, python, pythonPackages,
   libpcap, openssl, ndn-cxx }:
 let
-  version = "0.5.1";
+  version = "0.6.6";
 in
 stdenv.mkDerivation {
   name = "nfd-${version}";
@@ -9,24 +9,16 @@ stdenv.mkDerivation {
     owner = "named-data";
     repo = "NFD";
     rev = "NFD-${version}";
-    sha256 = "1qd02xr7iic0d9mca1m2ps1cxb7z3hj7llmyvxx0fc1jl8djvy9z";
+    sha256 = "0y86x9h6wk2n9cfxgnmm0h89kjdv01i7pbf189354yc2ylndmbgh";
   };
-  buildInputs = [ libpcap doxygen boost pkgconfig python pythonPackages.sphinx
+  buildInputs = [ wafHook
+                  libpcap doxygen boost pkgconfig python pythonPackages.sphinx
                   openssl ndn-cxx ];
-  preConfigure = ''
-    patchShebangs waf
-    ./waf configure \
-      --boost-includes="${boost.dev}/include" \
-      --boost-libs="${boost.out}/lib" \
-      --without-websocket \
-      --prefix="$out"
-  '';
-  buildPhase = ''
-    ./waf
-  '';
-  installPhase = ''
-    ./waf install
-  '';
+  wafConfigureFlags = [
+     "--boost-includes=${boost.dev}/include"
+     "--boost-libs=${boost.out}/lib"
+     "--without-websocket"
+  ];
   # Even though there are binaries, they don't get put in "bin" by default, so
   # this ordering seems to be a better one. ~ C.
   outputs = [ "out" "dev" ];
diff --git a/pkgs/tools/networking/named-data/ndn-tools/default.nix b/pkgs/tools/networking/named-data/ndn-tools/default.nix
index 0332c407cfb3..b79cbf1154d7 100644
--- a/pkgs/tools/networking/named-data/ndn-tools/default.nix
+++ b/pkgs/tools/networking/named-data/ndn-tools/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, fetchFromGitHub, openssl, boost, pkgconfig,
+{ stdenv, fetchFromGitHub, wafHook, openssl, boost, pkgconfig,
   python, pythonPackages, libpcap, git, ndn-cxx }:
 let
-  version = "0.4";
+  version = "0.6.4";
 in stdenv.mkDerivation {
   name = "ndn-tools-${version}";
 
@@ -9,24 +9,15 @@ in stdenv.mkDerivation {
     owner = "named-data";
     repo = "ndn-tools";
     rev = "ndn-tools-${version}";
-    sha256 = "19mrsbhv67ps3l2c8hds9d0gwjawpq1a3jnb917qqig0n6zs29vz";
+    sha256 = "1sjhyhc9ww38vyf3qmjzh5c4c0jc43ypzjmpqwsbq8y5zzln0gfx";
   };
 
-  buildInputs = [ libpcap openssl boost pkgconfig python pythonPackages.sphinx git ndn-cxx ];
-  preConfigure = ''
-    patchShebangs waf
-    ./waf configure \
-      --boost-includes="${boost.dev}/include" \
-      --boost-libs="${boost.out}/lib" \
-      --prefix="$out"
-  '';
-  buildPhase = ''
-    ./waf
-  '';
-  installPhase = ''
-    ./waf install
-  '';
-  outputs = [ "out" "dev" "doc" ];
+  buildInputs = [ wafHook libpcap openssl boost pkgconfig python pythonPackages.sphinx git ndn-cxx ];
+  wafConfigureFlags = [
+    "--boost-includes=${boost.dev}/include"
+    "--boost-libs=${boost.out}/lib"
+  ];
+  outputs = [ "out" "dev" "man" ];
   meta = with stdenv.lib; {
     homepage = "http://named-data.net/";
     description = "Named Data Neworking (NDN) Essential Tools";
diff --git a/pkgs/tools/networking/named-data/repo-ng/default.nix b/pkgs/tools/networking/named-data/repo-ng/default.nix
index 4e6dbdc1f93f..78cf883a5fbe 100644
--- a/pkgs/tools/networking/named-data/repo-ng/default.nix
+++ b/pkgs/tools/networking/named-data/repo-ng/default.nix
@@ -1,37 +1,28 @@
-{ stdenv, fetchFromGitHub, openssl, doxygen, boost, sqlite, pkgconfig,
+{ stdenv, fetchFromGitHub, wafHook, openssl, doxygen, boost, sqlite, pkgconfig,
   python, pythonPackages, libpcap, ndn-cxx }:
 let
-  version = "42290b";
+  version = "3c8431";
 in
 stdenv.mkDerivation {
   name = "repo-ng-0.1-${version}";
   src = fetchFromGitHub {
     owner = "named-data";
     repo = "repo-ng";
-    rev = "42290b2b12b06ccbb028f04367f016f924f213e3";
-    sha256 = "0xlgc6ahswpjq1fbxs5kr7xh0ilbkz7vpwaildd8fcglvi2814yn";
+    rev = "3c843162f812ea22972d82fe7a834fac3f3ae2d5";
+    sha256 = "0pdinvq3cf458bmm2mxdlidrmmr38in1563ra8q0ch3wp45va2di";
   };
-  buildInputs = [ libpcap openssl doxygen boost sqlite pkgconfig
+  buildInputs = [ wafHook libpcap openssl doxygen boost sqlite pkgconfig
                   python pythonPackages.sphinx ndn-cxx ];
-  preConfigure = ''
-    patchShebangs waf
-    ./waf configure \
-      --boost-includes="${boost.dev}/include" \
-      --boost-libs="${boost.out}/lib" \
-      --with-tests \
-      --prefix="$out"
-  '';
-  buildPhase = ''
-    ./waf
-  '';
+  wafConfigureFlags = [
+    "--boost-includes=${boost.dev}/include"
+    "--boost-libs=${boost.out}/lib"
+    "--with-tests"
+  ];
   # The tests can run but may fail. ~ C.
   doCheck = false;
   checkPhase = ''
     build/unit-tests
   '';
-  installPhase = ''
-    ./waf install
-  '';
   # NB: Outputs not split because there's only binaries in the output. ~ C.
   meta = with stdenv.lib; {
     homepage = "http://named-data.net/";
