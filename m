From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] niftyseg: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:40:58 +0000
Message-ID: <605543.patch.4e64acd2aa1f@nixpkgs.nixlore.dev>
In-Reply-To: <605543@nixpkgs.nixlore.dev>
References: <605543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605543/commits/4e64acd2aa1f0a0960176080d086a0916d427dc7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ni/niftyseg/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/niftyseg/package.nix b/pkgs/by-name/ni/niftyseg/package.nix
index 3d2f1cdc869d..9f77bf1b540d 100644
--- a/pkgs/by-name/ni/niftyseg/package.nix
+++ b/pkgs/by-name/ni/niftyseg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   eigen,
   zlib,
@@ -18,8 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-FDthq1ild9XOw3E3O7Lpfn6hBF1Frhv1NxfEA8500n8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
+    bashNonInteractive # Shebang of LoAd_brainonly.sh
     eigen
     zlib
   ];
