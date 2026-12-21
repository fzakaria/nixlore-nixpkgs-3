From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] connectome-workbench: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:40:54 +0000
Message-ID: <605543.patch.1baf454687dc@nixpkgs.nixlore.dev>
In-Reply-To: <605543@nixpkgs.nixlore.dev>
References: <605543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605543/commits/1baf454687dc3b0ae8d9976adf277a59e4152605
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/co/connectome-workbench/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/connectome-workbench/package.nix b/pkgs/by-name/co/connectome-workbench/package.nix
index 01e021edc0f7..a71ed41d5008 100644
--- a/pkgs/by-name/co/connectome-workbench/package.nix
+++ b/pkgs/by-name/co/connectome-workbench/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  bashNonInteractive,
   cmake,
   libGL,
   libGLU,
@@ -42,12 +43,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = "-fpermissive";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of wb_shortcuts
     libGL
     libGLU
   ]
