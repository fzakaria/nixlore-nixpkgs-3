From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domoticz: 2026.4 -> 2027.1
Date: Sat, 02 Jan 2027 00:56:42 +0000
Message-ID: <610385.patch.2213a12b18f7@nixpkgs.nixlore.dev>
In-Reply-To: <610385@nixpkgs.nixlore.dev>
References: <610385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610385/commits/2213a12b18f7a5ec263e02761295fa147806b3f1
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/domoticz/domoticz/blob/2027.1/History.txt
---
 doc/release-notes/rl-2705.section.md |  3 +++
 pkgs/by-name/do/domoticz/package.nix | 14 +++++++-------
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 675b4c5d2cff..801b67e4f5a8 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -176,6 +176,9 @@
 
 - GHC no longer uses the deprecated gold linker on certain GNU platforms. It now always uses the platform's default linker.
 
+- `domoticz` was updated to 2027.1, sometimes requiring device reinitialization, dashboard recreations, etc.
+  See upstream [history.txt](https://github.com/domoticz/domoticz/blob/77d442ffa7457b39c6d4b5fb52c528fe6ca792b7/History.txt) for notes.
+
 - `ente-desktop` has been updated to [2.0.0](https://ente.com/blog/photos-desktop-v2/).
   Navigation has moved to the left sidebar, and Albums and People now have separate pages.
 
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
