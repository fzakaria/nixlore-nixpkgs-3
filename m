From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mkLibretroCore: remove the retroarch launcher
Date: Tue, 29 Dec 2026 02:12:57 +0000
Message-ID: <608778.patch.c6269bbf878b@nixpkgs.nixlore.dev>
In-Reply-To: <608778@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778/commits/c6269bbf878b1bd74fd9f62c7504f0194f6cb01c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229021257.6DQv8lQbQ3v73bXoEQb5DfddYlXoUyFK4_DLm9K64ZI@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 doc/release-notes/rl-2705.section.md           |  5 ++---
 .../package.nix                                |  5 +++--
 .../li/libretroPackages/mkLibretroCore.nix     | 18 ++----------------
 3 files changed, 7 insertions(+), 21 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 663966da39d5..6be17f42940d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -42,9 +42,8 @@
   The `i7` command no longer exists upstream; use `inform7` to compile projects and `inblorb` to package releases.
   See the [upstream release notes](https://github.com/ganelson/inform/releases/tag/v10.1.2).
 
-- `libretro` cores no longer include a `retroarch-<core>` launcher by default.
-  Use `retroarch.withCores (cores: [ cores.mgba ])` instead, or run `${lib.getExe retroarch-bare} -L ${libretro.mgba}/lib/retroarch/cores/mgba_libretro.so`.
-  To get the launcher back, use `libretro.mgba.overrideAttrs { includeRetroArch = true; }`.
+- `libretro` cores no longer include a `retroarch-<core>` launcher, and the `includeRetroArch` option has been removed.
+  Use `retroarch.withCores (cores: [ cores.mgba ])` instead, or run `${lib.getExe retroarch-bare} -L ${libretro.mgba}/lib/retroarch/cores/${libretro.mgba.coreFilename}`.
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
diff --git a/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix b/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
index 244b8779c170..530a8101097e 100644
--- a/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
+++ b/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   pkgs,
   lib,
+  retroarch-bare,
   runtimeShell,
   cores ? [ ],
 }:
@@ -14,9 +15,9 @@ let
     nohup sh -c "sleep 10 && ${exec} '$@' -f;pkill -SIGCONT kodi"
   '';
   scriptSh = exec: pkgs.writeScript ("kodi-" + exec.name) (script exec.path);
-  execs = map (core: rec {
+  execs = map (core: {
     name = core.core;
-    path = core.overrideAttrs { includeRetroArch = true; } + "/bin/retroarch-" + name;
+    path = "${lib.getExe retroarch-bare} -L ${core}${core.libretroCore}/${core.coreFilename}";
   }) cores;
 in
 
diff --git a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
index c4573179ad45..285052239d5a 100644
--- a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
+++ b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
@@ -2,7 +2,6 @@
   # Deps
   lib,
   stdenv,
-  makeWrapper,
   retroarch-bare,
   unstableGitUpdater,
   zlib,
@@ -15,7 +14,6 @@ lib.extendMkDerivation {
     "core"
     "extraBuildInputs"
     "extraNativeBuildInputs"
-    "includeRetroArch"
     "libretroCore"
     "normalizeCore"
   ];
@@ -37,26 +35,21 @@ lib.extendMkDerivation {
       ## The core filename is derived from the core name
       ## Setting `normalizeCore` to `true` will convert `-` to `_` on the core filename
       normalizeCore ? true,
-      ## Whether to include a wrapper script which launches this core with RetroArch
-      ## Off by default, it makes the core rebuild with every retroarch-bare update
-      includeRetroArch ? false,
       ...
     }:
     let
       d2u = if normalizeCore then (lib.replaceStrings [ "-" ] [ "_" ]) else (x: x);
       coreDir = placeholder "out" + libretroCore;
       coreFilename = "${d2u core}_libretro${stdenv.hostPlatform.extensions.sharedLibrary}";
-      mainProgram = "retroarch-${core}";
     in
     {
       pname = "libretro-${core}";
 
       buildInputs = [ zlib ] ++ extraBuildInputs;
-      nativeBuildInputs = lib.optional finalAttrs.includeRetroArch makeWrapper ++ extraNativeBuildInputs;
+      nativeBuildInputs = extraNativeBuildInputs;
 
       inherit
         enableParallelBuilding
-        includeRetroArch
         makefile
         strictDeps
         ;
@@ -86,18 +79,12 @@ lib.extendMkDerivation {
         runHook preInstall
 
         install -Dt ${coreDir} ${coreFilename}
-      ''
-      + lib.optionalString finalAttrs.includeRetroArch ''
-        makeWrapper ${retroarch-bare}/bin/retroarch $out/bin/${mainProgram} \
-          --add-flags "-L ${coreDir}/${coreFilename}"
-      ''
-      + ''
 
         runHook postInstall
       '';
 
       passthru = {
-        inherit core libretroCore;
+        inherit core coreFilename libretroCore;
         # libretro repos sometimes has a fake tag like "Current", ignore
         # it by setting hardcodeZeroVersion
         updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
@@ -108,7 +95,6 @@ lib.extendMkDerivation {
         inherit (retroarch-bare.meta) platforms;
         teams = [ lib.teams.libretro ];
       }
-      // lib.optionalAttrs finalAttrs.includeRetroArch { inherit mainProgram; }
       // meta;
     };
 }
