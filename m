From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdadl-sdk: 6.0 -> 10.2
Date: Wed, 19 Apr 2017 21:19:02 +0000
Message-ID: <25037.patch.5fac177ca0f8@nixpkgs.nixlore.dev>
In-Reply-To: <25037@nixpkgs.nixlore.dev>
References: <25037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25037/commits/5fac177ca0f8cdc60745f6fbcdef73bd13d89ca6
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/amdadl-sdk/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/misc/amdadl-sdk/default.nix b/pkgs/development/misc/amdadl-sdk/default.nix
index c177d8fe03fd..08fede61c018 100644
--- a/pkgs/development/misc/amdadl-sdk/default.nix
+++ b/pkgs/development/misc/amdadl-sdk/default.nix
@@ -1,13 +1,13 @@
 { requireFile, stdenv, unzip }:
 
 stdenv.mkDerivation rec {
-  version = "6.0";
+  version = "10.2";
   name = "amdadl-sdk-${version}";
 
   src = requireFile {
-    name = "ADL_SDK_6.0.zip";
+    name = "ADL_SDK_V10.2.zip";
     url = http://developer.amd.com/tools-and-sdks/graphics-development/display-library-adl-sdk/;
-    sha256 = "429f4fd1edebb030d6366f4e0a877cf105e4383f7dd2ccf54e5aef8f2e4242c9";
+    sha256 = "6f6de218cff77fc14616332ef63d355d60d14849b37f8f10e1a9f4edf36c8017";
   };
 
   buildInputs = [ unzip ];
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     #Build adlutil
     cd adlutil
-    gcc main.c -o adlutil -DLINUX -ldl -I ../include/ 
+    g++ -fpermissive main.c -o adlutil -DLINUX -ldl -I ../include/
     cd ..
   '';
 
