From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] spin: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:18 +0000
Message-ID: <605490.patch.f2f437188c82@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/f2f437188c82439dcb6f28a5b894f552bfb55170
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/sp/spin/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spin/package.nix b/pkgs/by-name/sp/spin/package.nix
index f9e2a320c67f..eb528c3401b9 100644
--- a/pkgs/by-name/sp/spin/package.nix
+++ b/pkgs/by-name/sp/spin/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   bison,
   gcc,
@@ -30,8 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-drvQXfDZCZRycBZt/VNngy8zs4XVJg+d1b4dQXVcyFU=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ bison ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    bison
+  ];
+  buildInputs = [ bashNonInteractive ]; # Shebang of ispin.tcl
 
   sourceRoot = "${finalAttrs.src.name}/Src";
 
