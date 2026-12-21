From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pkgdiff: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:54:13 +0000
Message-ID: <605551.patch.740f92de1988@nixpkgs.nixlore.dev>
In-Reply-To: <605551@nixpkgs.nixlore.dev>
References: <605551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605551/commits/740f92de1988002c86230ec50ed84321f7d4a87a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pk/pkgdiff/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkgdiff/package.nix b/pkgs/by-name/pk/pkgdiff/package.nix
index 457238060ea2..345aa2016ec1 100644
--- a/pkgs/by-name/pk/pkgdiff/package.nix
+++ b/pkgs/by-name/pk/pkgdiff/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   perl,
   wdiff,
 }:
@@ -18,8 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-/xhORi/ZHC4B2z6UYPOvDzfgov1DcozRjX0K1WYrqXM=";
   };
 
-  buildInputs = [ perl ];
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+  __structuredAttrs = true;
+  buildInputs = [
+    bashNonInteractive # Shebangs of java-dump.sh and rfcdiff-1.41-CUSTOM.sh
+    perl
+  ];
+  nativeBuildInputs = [
+    makeWrapper
+    perl # Runs Makefile.pl
+  ];
 
   dontBuild = true;
 
