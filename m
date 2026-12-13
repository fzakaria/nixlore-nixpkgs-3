From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nelua: add versionCheckHook
Date: Sun, 13 Dec 2026 22:31:16 +0000
Message-ID: <602095.patch.3c73d616ccb5@nixpkgs.nixlore.dev>
In-Reply-To: <602095@nixpkgs.nixlore.dev>
References: <602095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602095/commits/3c73d616ccb5f65903dfd4c833b415f7e9616d60
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the installed compiler catches breakage that the luacheck pass
in checkPhase cannot see. `--version` reports the pinned git hash rather
than the unstable version, so match on that. The launcher script needs
coreutils from PATH and the compiler reads HOME, so keep both.

Also set meta.mainProgram.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ne/nelua/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ne/nelua/package.nix b/pkgs/by-name/ne/nelua/package.nix
index 4bb2f1777ed6..1b39d908da71 100644
--- a/pkgs/by-name/ne/nelua/package.nix
+++ b/pkgs/by-name/ne/nelua/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   lua55Packages,
+  versionCheckHook,
   unstableGitUpdater,
 }:
 
@@ -29,6 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  # `--version` prints the pinned git hash instead of the unstable version
+  preVersionCheck = "version=${finalAttrs.src.rev}";
+  # the launcher script uses coreutils from PATH, and the compiler reads HOME
+  versionCheckKeepEnvironment = [
+    "HOME"
+    "PATH"
+  ];
+
   passthru.updateScript = unstableGitUpdater {
     # no releases, only stale "latest" tag
     hardcodeZeroVersion = true;
@@ -38,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Minimal, efficient, statically-typed and meta-programmable systems programming language heavily inspired by Lua, which compiles to C and native code";
     homepage = "https://nelua.io/";
     license = lib.licenses.mit;
+    mainProgram = "nelua";
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
