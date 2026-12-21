From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] colormake: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:54:09 +0000
Message-ID: <605551.patch.305a798424cb@nixpkgs.nixlore.dev>
In-Reply-To: <605551@nixpkgs.nixlore.dev>
References: <605551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605551/commits/305a798424cb81f7bd889608faf3f690020667bb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/co/colormake/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colormake/package.nix b/pkgs/by-name/co/colormake/package.nix
index 956426095036..c34e3b8948bc 100644
--- a/pkgs/by-name/co/colormake/package.nix
+++ b/pkgs/by-name/co/colormake/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   perl,
 }:
 
@@ -9,7 +10,13 @@ stdenv.mkDerivation {
   pname = "colormake";
   version = "2.1.0";
 
-  buildInputs = [ perl ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebang of colormake
+    perl
+  ];
 
   src = fetchFromGitHub {
     owner = "pagekite";
