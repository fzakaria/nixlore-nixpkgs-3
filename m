From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domoticz: 2026.4 -> 2027.1
Date: Sat, 02 Jan 2027 00:56:42 +0000
Message-ID: <610385.patch.3509bde2f48c@nixpkgs.nixlore.dev>
In-Reply-To: <610385@nixpkgs.nixlore.dev>
References: <610385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610385/commits/3509bde2f48c01f399c7d93e179d75949a2b2d70
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/domoticz/domoticz/blob/2027.1/History.txt
---
 pkgs/by-name/do/domoticz/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
index 002269a48618..fea885abfb74 100644
--- a/pkgs/by-name/do/domoticz/package.nix
+++ b/pkgs/by-name/do/domoticz/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   cmake,
-  python3,
+  python315,
   openssl,
   pkg-config,
   mosquitto,
@@ -17,26 +17,26 @@
   git,
   libusb-compat-0_1,
   cereal,
-  minizip,
+  minizip-ng-compat,
   versionCheckHook,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "domoticz";
-  version = "2026.4";
+  version = "2027.1";
 
   src = fetchFromGitHub {
     owner = "domoticz";
     repo = "domoticz";
     tag = finalAttrs.version;
-    hash = "sha256-zuZI/2VD5nDg2nK8ivqMHXEDLQTcSONCVOI+KCN19B4=";
+    hash = "sha256-zkfrp4eyxdpm5BSzll29oWof6e5qT5YxaPrkxD2/kNo=";
     fetchSubmodules = true;
   };
 
   buildInputs = [
     openssl
-    python3
+    python315
     mosquitto
     lua5_3
     sqlite
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     git
     libusb-compat-0_1
     cereal
-    minizip
+    minizip-ng-compat
   ];
 
   nativeBuildInputs = [
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/bin
     cp domoticz $out/bin
-    wrapProgram $out/bin/domoticz --set LD_LIBRARY_PATH ${python3}/lib;
+    wrapProgram $out/bin/domoticz --set LD_LIBRARY_PATH ${python315}/lib;
   '';
 
   nativeInstallCheckInputs = [
