From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mkLibretroCore: disable the retroarch launcher by default
Date: Tue, 29 Dec 2026 02:12:54 +0000
Message-ID: <608778.patch.cce9017d20b6@nixpkgs.nixlore.dev>
In-Reply-To: <608778@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778/commits/cce9017d20b65ebfe1d6397d059ef11cedeec157
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229021254.Su8GRBbLnqZlqKtvagVmJmO4ERoXrErFHMeKSo0vl5k@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 doc/release-notes/rl-2705.section.md                       | 4 ++++
 .../ko/kodi-retroarch-advanced-launchers/package.nix       | 2 +-
 pkgs/by-name/li/libretroPackages/mkLibretroCore.nix        | 4 ++--
 pkgs/by-name/lu/ludo/package.nix                           | 7 +------
 pkgs/by-name/re/retroarch-bare/wrapper.nix                 | 5 +----
 5 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index ed92d191b638..663966da39d5 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -42,6 +42,10 @@
   The `i7` command no longer exists upstream; use `inform7` to compile projects and `inblorb` to package releases.
   See the [upstream release notes](https://github.com/ganelson/inform/releases/tag/v10.1.2).
 
+- `libretro` cores no longer include a `retroarch-<core>` launcher by default.
+  Use `retroarch.withCores (cores: [ cores.mgba ])` instead, or run `${lib.getExe retroarch-bare} -L ${libretro.mgba}/lib/retroarch/cores/mgba_libretro.so`.
+  To get the launcher back, use `libretro.mgba.overrideAttrs { includeRetroArch = true; }`.
+
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
diff --git a/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix b/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
index 25046e03b9e7..244b8779c170 100644
--- a/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
+++ b/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
@@ -16,7 +16,7 @@ let
   scriptSh = exec: pkgs.writeScript ("kodi-" + exec.name) (script exec.path);
   execs = map (core: rec {
     name = core.core;
-    path = core + "/bin/retroarch-" + name;
+    path = core.overrideAttrs { includeRetroArch = true; } + "/bin/retroarch-" + name;
   }) cores;
 in
 
diff --git a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
index f03f88017445..c4573179ad45 100644
--- a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
+++ b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
@@ -38,8 +38,8 @@ lib.extendMkDerivation {
       ## Setting `normalizeCore` to `true` will convert `-` to `_` on the core filename
       normalizeCore ? true,
       ## Whether to include a wrapper script which launches this core with RetroArch
-      ## Off on darwin, where retroarch-bare is broken
-      includeRetroArch ? !stdenv.hostPlatform.isDarwin,
+      ## Off by default, it makes the core rebuild with every retroarch-bare update
+      includeRetroArch ? false,
       ...
     }:
     let
diff --git a/pkgs/by-name/lu/ludo/package.nix b/pkgs/by-name/lu/ludo/package.nix
index ad2866e8c6ab..501ad5ea33f2 100644
--- a/pkgs/by-name/lu/ludo/package.nix
+++ b/pkgs/by-name/lu/ludo/package.nix
@@ -42,12 +42,7 @@ stdenvNoCC.mkDerivation {
     inherit cores;
     unwrapped = ludo-unwrapped;
     # Example: ludo.withCores (cores: [ cores.mgba cores.snes9x ])
-    # The cores' RetroArch launchers are of no use here
-    withCores =
-      selectCores:
-      ludo.override {
-        cores = map (core: core.overrideAttrs { includeRetroArch = false; }) (selectCores libretro);
-      };
+    withCores = selectCores: ludo.override { cores = selectCores libretro; };
   };
 
   meta = {
diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index c1a65bee3976..3cd3b351f649 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -10,9 +10,6 @@
 }:
 
 let
-  # The core launchers are of no use here, and they would make the cores
-  # rebuild with every retroarch-bare update
-  coresWithoutLauncher = map (c: c.overrideAttrs { includeRetroArch = false; }) cores;
   # All cores should be located in the same path after symlinkJoin,
   # but let's be safe here
   coresPath = lib.lists.unique (map (c: c.libretroCore) cores);
@@ -33,7 +30,7 @@ symlinkJoin {
   pname = "retroarch-with-cores";
   version = lib.getVersion retroarch-bare;
 
-  paths = [ retroarch-bare ] ++ coresWithoutLauncher;
+  paths = [ retroarch-bare ] ++ cores;
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
