From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] indi-3rdparty: 2.2.5 -> 2.2.6
Date: Sat, 19 Dec 2026 14:56:50 +0000
Message-ID: <604689.patch.895e6c5b5b9b@nixpkgs.nixlore.dev>
In-Reply-To: <604689@nixpkgs.nixlore.dev>
References: <604689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604689/commits/895e6c5b5b9b11f85d5123461135da0926bdfedc
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../astronomy/indilib/indi-3rdparty.nix       | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index 550699a876a8..d6ddf301cb3a 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -10,6 +10,7 @@
   cfitsio,
   fetchFromGitHub,
   gtest,
+  hidapi,
   libusb1,
   libusb-compat-0_1,
   zlib,
@@ -28,7 +29,9 @@
   libpng,
   libraw,
   ninja,
+  nlohmann_json,
   nut,
+  python3,
   glib,
   systemdLibs,
   urjtag,
@@ -41,13 +44,13 @@
 }:
 
 let
-  thirdparty_version = "2.2.5";
+  version = "2.2.6";
   fxload = libusb1.override { withExamples = true; };
-  src-3rdparty = fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "indilib";
     repo = "indi-3rdparty";
-    rev = "v${thirdparty_version}";
-    hash = "sha256-q7S+PIiU2Pil+qCD/Wuz6DR+mEIN4b99vxq2ZclX15o=";
+    rev = "v${version}";
+    hash = "sha256-V03gCCDBnj9cOHn6GA1qrLeZHKMQn0j2TJASFY4KwGs=";
   };
 
   buildIndi3rdParty =
@@ -58,8 +61,6 @@ let
       cmakeFlags ? [ ],
       postInstall ? "",
       doCheck ? true,
-      version ? thirdparty_version,
-      src ? src-3rdparty,
       meta ? { },
       ...
     }:
@@ -586,7 +587,7 @@ in
 
   indi-aagcloudwatcher-ng = buildIndi3rdParty {
     pname = "indi-aagcloudwatcher-ng";
-    buildInputs = [ indilib ];
+    buildInputs = [ indilib gtest ];
   };
 
   indi-ahp-xc = buildIndi3rdParty {
@@ -640,6 +641,7 @@ in
     buildInputs = [
       cfitsio
       indilib
+      hidapi
       libasi
       libusb1
       zlib
@@ -666,6 +668,7 @@ in
     buildInputs = [
       cfitsio
       indilib
+      hidapi
       libastroasis
       libusb1
       zlib
@@ -699,6 +702,7 @@ in
     buildInputs = [
       indilib
       libnova
+      nlohmann_json
       zeromq
     ];
   };
@@ -962,6 +966,7 @@ in
     buildInputs = [
       indilib
       libnova
+      python3
     ];
   };
 
@@ -1016,6 +1021,7 @@ in
       indilib
       libnova
       libusb1
+      nlohmann_json
       zlib
     ];
     propagatedBuildInputs = [ libqhy ];
@@ -1117,6 +1123,7 @@ in
     pname = "indi-sx";
     buildInputs = [
       cfitsio
+      hidapi
       indilib
       libusb1
     ];
@@ -1172,6 +1179,7 @@ in
     buildInputs = [
       curl
       indilib
+      nlohmann_json
     ];
   };
 
