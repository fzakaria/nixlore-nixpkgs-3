From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-swap: 280 -> 287
Date: Fri, 01 Jan 2027 17:49:26 +0000
Message-ID: <610233.patch.fa9ba33ba7ff@nixpkgs.nixlore.dev>
In-Reply-To: <610233@nixpkgs.nixlore.dev>
References: <610233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610233/commits/fa9ba33ba7fff766f1cf26dccd8a1f3feed980cb
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://www.github.com/mostlygeek/llama-swap/compare/v280...v287

Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v287
---
 pkgs/by-name/ll/llama-swap/package.nix | 6 ++++--
 pkgs/by-name/ll/llama-swap/ui.nix      | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index e8164c2d2742..297a6a0ba817 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -21,7 +21,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "llama-swap";
-  version = "280";
+  version = "287";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildGo127Module (finalAttrs: {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6rN/iTjQvxPFrZxHGfgh82dJowmumlG+hASr/HCMrj0=";
+    hash = "sha256-IrTSJAsmTYxhLrFQtGW8bJR0LEkM3L2SmVrX6OH5iZ4=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -100,6 +100,8 @@ buildGo127Module (finalAttrs: {
     "docbot/gensource"
     # development tool run via `go generate ./docs`; not a user-facing binary
     "docs/gen"
+    # generates the README animation; not a user-facing binary
+    "cmd/svg-generator"
   ]
   ++ lib.optionals finalAttrs.doCheck [
     # some tests expect to execute `simple-something`; if it can't be executed
diff --git a/pkgs/by-name/ll/llama-swap/ui.nix b/pkgs/by-name/ll/llama-swap/ui.nix
index eb5f71f725d1..2f57e8072ec3 100644
--- a/pkgs/by-name/ll/llama-swap/ui.nix
+++ b/pkgs/by-name/ll/llama-swap/ui.nix
@@ -7,7 +7,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "${llama-swap.pname}-ui";
   inherit (llama-swap) version src;
-  npmDepsHash = "sha256-VDw00KHXSyShQgMXop4+3lSDcXMtQmdMeOak9HX8msk=";
+  npmDepsHash = "sha256-pd8HRJu0qW4CPKeGf6pbV05KinZwrZAvC8AbOMlcRjE=";
 
   postPatch = ''
     substituteInPlace vite.config.ts \
