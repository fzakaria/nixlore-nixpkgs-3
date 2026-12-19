From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] indilib: 2.2.5 -> 2.2.6.1
Date: Sat, 19 Dec 2026 14:56:49 +0000
Message-ID: <604689.patch.fe1c3e79347f@nixpkgs.nixlore.dev>
In-Reply-To: <604689@nixpkgs.nixlore.dev>
References: <604689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604689/commits/fe1c3e79347f94e4940c9a75f7be5c261d1578e8
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/indilib/default.nix     | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index 42a66a747895..d2a301c10780 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -12,12 +12,16 @@
   zlib,
   boost,
   libev,
+  liberfa,
   libnova,
   libtheora,
   libxisf,
   libjpeg,
   gsl,
+  hidapi,
+  httplib,
   fftw,
+  nlohmann_json,
   rtl-sdr-librtlsdr,
   gtest,
   udevCheckHook,
@@ -27,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "indilib";
-  version = "2.2.5";
+  version = "2.2.6.1";
 
   src = fetchFromGitHub {
     owner = "indilib";
     repo = "indi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3MA1+KfsxO5aV06/dRrPF/5u0p58vq6czX3Brtvd/AU=";
+    hash = "sha256-BWD6797ci0HXoNdCFD1IEe+L4cDJt0tA9GBYKdFzNVA=";
   };
 
   nativeBuildInputs = [
@@ -51,12 +55,16 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     fftw
     gsl
+    hidapi
+    httplib
     libev
+    liberfa
     libjpeg
     libnova
     libtheora
     libusb1
     libxisf
+    nlohmann_json
     rtl-sdr-librtlsdr
     zlib
   ];
@@ -64,9 +72,13 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DFIX_WARNINGS=OFF" # disable Werror, which can break the build on newer compilers
     "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DINDI_SYSTEM_HIDAPILIB=ON"
+    "-DINDI_SYSTEM_HTTPLIB=ON"
+    "-DINDI_SYSTEM_JSONLIB=ON"
     "-DUDEVRULES_INSTALL_DIR=lib/udev/rules.d"
   ]
   ++ lib.optionals finalAttrs.finalPackage.doCheck [
+    "-DINDI_SYSTEM_GTEST=ON"
     "-DINDI_BUILD_UNITTESTS=ON"
     "-DINDI_BUILD_INTEGTESTS=ON"
   ];
@@ -77,6 +89,11 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = !stdenv.hostPlatform.isDarwin;
   doInstallCheck = true;
 
+  # tests want to write to $HOME, create a temp home
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   # Socket address collisions between tests
   enableParallelChecking = false;
 
