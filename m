From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nfd: init at 0.5.1
Date: Wed, 28 Jun 2017 07:17:07 +0000
Message-ID: <26923.patch.eb246918edc4@nixpkgs.nixlore.dev>
In-Reply-To: <26923@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923/commits/eb246918edc4e01a5131b7de03eacfe1f4816a57
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And use fetchFromGitHub.
---
 .../development/libraries/ndn-cxx/default.nix | 10 ++++-
 pkgs/servers/named-data/nfd/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/named-data/nfd/default.nix

diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
index d461535ecef0..de1e5629c35a 100644
--- a/pkgs/development/libraries/ndn-cxx/default.nix
+++ b/pkgs/development/libraries/ndn-cxx/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation {
     rev = "a3bf4319ed483a4a6fe2c96b79ec4491d7217f00";
     sha256 = "076jhrjigisqz5n8dgxwd5fhimg69zhm834m7w9yvf9afgzrr50h";
   };
+
   nativeBuildInputs = [ pkgconfig wafHook ];
   buildInputs = [ openssl doxygen boost sqlite python pythonPackages.sphinx];
   wafConfigureFlags = [
@@ -19,6 +20,13 @@ stdenv.mkDerivation {
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
   ];
+
+  # To do battle with the tests, add --with-tests to the configure above. ~ C.
+  doCheck = false;
+  checkPhase = ''
+    LD_LIBRARY_PATH=build/ build/unit-tests
+  '';
+
   meta = with stdenv.lib; {
     homepage = "http://named-data.net/";
     description = "A Named Data Neworking (NDN) or Content Centric Networking (CCN) abstraction";
@@ -37,6 +45,6 @@ stdenv.mkDerivation {
     '';
     license = licenses.lgpl3;
     platforms = stdenv.lib.platforms.unix;
-    maintainers = [ maintainers.sjmackenzie ];
+    maintainers = with maintainers; [ sjmackenzie MostAwesomeDude ];
   };
 }
diff --git a/pkgs/servers/named-data/nfd/default.nix b/pkgs/servers/named-data/nfd/default.nix
new file mode 100644
index 000000000000..8386604d19d1
--- /dev/null
+++ b/pkgs/servers/named-data/nfd/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, doxygen, boost, pkgconfig, python, pythonPackages,
+  libpcap, openssl, ndn-cxx }:
+let
+  version = "0.5.1";
+in
+stdenv.mkDerivation {
+  name = "nfd-${version}";
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = "NFD";
+    rev = "NFD-${version}";
+    sha256 = "1qd02xr7iic0d9mca1m2ps1cxb7z3hj7llmyvxx0fc1jl8djvy9z";
+  };
+  buildInputs = [ libpcap doxygen boost pkgconfig python pythonPackages.sphinx
+                  openssl ndn-cxx ];
+  preConfigure = ''
+    patchShebangs waf
+    ./waf configure \
+      --boost-includes=${boost.dev}/include \
+      --boost-libs=${boost.out}/lib \
+      --prefix=$out
+  '';
+  buildPhase = ''
+    ./waf
+  '';
+  installPhase = ''
+    ./waf install
+  '';
+  # Even though there are binaries, they don't get put in "bin" by default, so
+  # this ordering seems to be a better one. ~ C.
+  outputs = [ "out" "dev" "doc" ];
+  meta = with stdenv.lib; {
+    homepage = "http://named-data.net/";
+    description = "Named Data Neworking (NDN) Forwarding Daemon";
+    license = licenses.gpl3;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ maintainers.MostAwesomeDude ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16e9a68c443a..62409598c378 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11354,7 +11354,11 @@ in
 
   captive-browser = callPackage ../applications/networking/browsers/captive-browser { };
 
+  ccnx = callPackage ../development/libraries/ccnx { };
+
+  # Named data networking (NDN) libraries and tooling.
   ndn-cxx = callPackage ../development/libraries/ndn-cxx { };
+  nfd = callPackage ../servers/named-data/nfd { };
 
   cddlib = callPackage ../development/libraries/cddlib {};
 
