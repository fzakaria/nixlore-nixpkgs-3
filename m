From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mkLibretroCore: add passthru.standalone
Date: Tue, 29 Dec 2026 02:12:58 +0000
Message-ID: <608778.patch.830d234e8e3e@nixpkgs.nixlore.dev>
In-Reply-To: <608778@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778/commits/830d234e8e3e3d43492f86a3d7b8296bccea0e6a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 doc/release-notes/rl-2705.section.md                      | 2 +-
 .../ko/kodi-retroarch-advanced-launchers/package.nix      | 3 +--
 pkgs/by-name/li/libretroPackages/mkLibretroCore.nix       | 8 +++++++-
 3 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 6be17f42940d..40097d5a456f 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -43,7 +43,7 @@
   See the [upstream release notes](https://github.com/ganelson/inform/releases/tag/v10.1.2).
 
 - `libretro` cores no longer include a `retroarch-<core>` launcher, and the `includeRetroArch` option has been removed.
-  Use `retroarch.withCores (cores: [ cores.mgba ])` instead, or run `${lib.getExe retroarch-bare} -L ${libretro.mgba}/lib/retroarch/cores/${libretro.mgba.coreFilename}`.
+  Use `retroarch.withCores (cores: [ cores.mgba ])` instead, or `libretro.mgba.standalone` for a launcher of a single core.
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
diff --git a/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix b/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
index 530a8101097e..f3e1f797b2be 100644
--- a/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
+++ b/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   pkgs,
   lib,
-  retroarch-bare,
   runtimeShell,
   cores ? [ ],
 }:
@@ -17,7 +16,7 @@ let
   scriptSh = exec: pkgs.writeScript ("kodi-" + exec.name) (script exec.path);
   execs = map (core: {
     name = core.core;
-    path = "${lib.getExe retroarch-bare} -L ${core}${core.libretroCore}/${core.coreFilename}";
+    path = lib.getExe core.standalone;
   }) cores;
 in
 
diff --git a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
index 285052239d5a..516f6598dffc 100644
--- a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
+++ b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
@@ -4,6 +4,7 @@
   stdenv,
   retroarch-bare,
   unstableGitUpdater,
+  writeShellScriptBin,
   zlib,
 }:
 
@@ -84,7 +85,12 @@ lib.extendMkDerivation {
       '';
 
       passthru = {
-        inherit core coreFilename libretroCore;
+        inherit core libretroCore;
+        # Launches only this core. Kept out of the core itself, so that it does
+        # not rebuild with every retroarch-bare update
+        standalone = writeShellScriptBin "retroarch-${core}" ''
+          exec ${lib.getExe retroarch-bare} -L ${finalAttrs.finalPackage}${libretroCore}/${coreFilename} "$@"
+        '';
         # libretro repos sometimes has a fake tag like "Current", ignore
         # it by setting hardcodeZeroVersion
         updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
