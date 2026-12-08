From: "Ninja3047" <1284324+Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ida-pro: 9.2.250908 -> 9.5.261026
Date: Tue, 08 Dec 2026 22:40:47 +0000
Message-ID: <599610.patch.62e0ad143417@nixpkgs.nixlore.dev>
In-Reply-To: <599610@nixpkgs.nixlore.dev>
References: <599610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599610/commits/62e0ad143417b5c4bc663e341bb41c9d12772694
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208224047.gcVuZ8qV5SdeLvH5pj0Xop3xac5JJHKs4rvWLRPfxD8@z>

Changelog: https://hex-rays.com/blog/ida-9.5-release
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/id/ida-pro/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/id/ida-pro/package.nix b/pkgs/by-name/id/ida-pro/package.nix
index 30a7c334a993..acd07b7b634f 100644
--- a/pkgs/by-name/id/ida-pro/package.nix
+++ b/pkgs/by-name/id/ida-pro/package.nix
@@ -12,6 +12,22 @@
 }:
 let
   pythonForIDA = pkgs.python313.withPackages (ps: with ps; [ rpyc ]);
+
+  # stdenv's patchelf corrupts the bundled Shiboken library, and 0.19.2 leaves
+  # git-ida crashing after its interpreter and RPATH are rewritten.
+  # Drop this override once patchelfUnstable includes the 0.19.3 fixes.
+  patchelf = pkgs.patchelfUnstable.overrideAttrs (
+    finalAttrs: _: {
+      version = "0.19.3";
+      src = pkgs.fetchFromGitHub {
+        owner = "NixOS";
+        repo = "patchelf";
+        tag = finalAttrs.version;
+        hash = "sha256-jeHuH5wi8yEs148ApY636xkVhp4jT5tRZHTluW4AQtY=";
+      };
+    }
+  );
+
   patchScript = lib.concatMapStringsSep "\n" (
     p:
     let
@@ -24,14 +40,14 @@ let
 in
 pkgs.stdenv.mkDerivation rec {
   pname = "ida-pro";
-  version = "9.2.250908";
+  version = "9.5.261026";
   strictDeps = true;
   __structuredAttrs = true;
 
   src = pkgs.requireFile {
-    name = "ida-pro_92_x64linux.run";
+    name = "ida-pro_95_x64linux.run";
     url = "https://my.hex-rays.com/";
-    sha256 = "aadd0f8ae972b84f94f2a974834abf1619f3bd933b3b4d8275f9c50008d05ae1";
+    hash = "sha256-+LvHkEq3qxuGS7qmmDdDltUq+s08OUA9tt/y0M81UHU=";
   };
 
   desktopItem = pkgs.makeDesktopItem {
@@ -46,6 +62,7 @@ pkgs.stdenv.mkDerivation rec {
   desktopItems = [ desktopItem ];
 
   nativeBuildInputs = with pkgs; [
+    patchelf
     makeWrapper
     copyDesktopItems
     autoPatchelfHook
@@ -143,7 +160,7 @@ pkgs.stdenv.mkDerivation rec {
     # Also, hack the PATH so that pythonForIDA is used over the system python.
     for bb in ida; do
       wrapProgram $IDADIR/$bb \
-        --prefix IDADIR : $IDADIR \
+        --set IDADIR $IDADIR \
         --prefix QT_PLUGIN_PATH : $IDADIR/plugins/platforms \
         --prefix PYTHONPATH : $out/bin/idalib/python \
         --prefix PATH : ${pythonForIDA}/bin:$IDADIR \
