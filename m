From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] indilib: 2.2.5 -> 2.2.6.1
Date: Sat, 19 Dec 2026 14:56:49 +0000
Message-ID: <604689.patch.f5956a854e31@nixpkgs.nixlore.dev>
In-Reply-To: <604689@nixpkgs.nixlore.dev>
References: <604689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604689/commits/f5956a854e3135efc4fbaf400bc65067b49d54d3
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219145649.YAyIiQON45miLNynWqvPwOGcNAeEgMECNQoDDG3_Id4@z>

---
 .../science/astronomy/indilib/default.nix     | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index 42a66a747895..0231650a4d1c 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -5,6 +5,7 @@
   bash,
   cmake,
   pkg-config,
+  writableTmpDirAsHomeHook,
   cfitsio,
   curl,
   libusb1,
@@ -12,12 +13,16 @@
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
@@ -27,13 +32,13 @@
 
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
@@ -41,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  # tests need writable home
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   nativeInstallCheckInputs = [
     udevCheckHook
   ];
@@ -51,12 +61,16 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -64,9 +78,13 @@ stdenv.mkDerivation (finalAttrs: {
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
