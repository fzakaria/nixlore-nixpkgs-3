From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domoticz: 2026.4 -> 2027.1
Date: Sat, 02 Jan 2027 17:14:17 +0000
Message-ID: <610683.patch.1cf61cd61d94@nixpkgs.nixlore.dev>
In-Reply-To: <610683@nixpkgs.nixlore.dev>
References: <610683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610683/commits/1cf61cd61d94fdf7d50f4bd05836539e7e6179ea
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/domoticz/domoticz/compare/2026.4...2027.1

Changelog: https://github.com/domoticz/domoticz/blob/2027.1/History.txt
---
 doc/release-notes/rl-2705.section.md | 3 +++
 pkgs/by-name/do/domoticz/package.nix | 8 ++++----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 41ea1a195dcf..72f51f0b53a0 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -191,6 +191,9 @@
 
 - `matrix-tuwunel` has been updated from 1.x to 2.x, where it changed its configuration from a flat set to a nested set, moving many options in the process. tuwunel currently still supports the old option names, which conflict with the new ones and will not be accepted starting version 3.x. The module defaults are now using the new option names. If both a new and an old option are set, the old option will take precedence. To update, look at the [new configuration reference](https://matrix-construct.github.io/tuwunel/configuration/examples.html) and update the config names accordingly.
 
+- `domoticz` had been updated to 2027.1, which may require you to readd devices, reinitialized dashboards, etc.
+  For more information see the [release notes](https://github.com/domoticz/domoticz/blob/2027.1/History.txt)).
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 - `renode-bin` and `renode-unstable-bin` have been removed. Use `renode` and `renode-unstable`, which are built from source and also support `aarch64-linux`. The old names are deprecated aliases.
diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
index 002269a48618..8e01cbc70e6f 100644
--- a/pkgs/by-name/do/domoticz/package.nix
+++ b/pkgs/by-name/do/domoticz/package.nix
@@ -17,20 +17,20 @@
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
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     git
     libusb-compat-0_1
     cereal
-    minizip
+    minizip-ng-compat
   ];
 
   nativeBuildInputs = [
