From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] materialize: fix build with newer rustc
Date: Wed, 23 Dec 2026 12:41:13 +0000
Message-ID: <606395.patch.3983f0675cd8@nixpkgs.nixlore.dev>
In-Reply-To: <606395@nixpkgs.nixlore.dev>
References: <606395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606395/commits/3983f0675cd853b17a6cc2c37cadda1b6e1516ce
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223124113.GI2U2_PCo-kz5ZbyyCXHziWRacecgVuf38nBTMdWgFI@z>

---
 pkgs/by-name/ma/materialize/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
index 01c45aa5988c..bc44f88613cb 100644
--- a/pkgs/by-name/ma/materialize/package.nix
+++ b/pkgs/by-name/ma/materialize/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  fetchpatch2,
   rustPlatform,
   fetchFromGitHub,
   protobuf,
@@ -110,6 +111,16 @@ rustPlatform.buildRustPackage rec {
       --replace-fail _Materialize root
     substituteInPlace ./src/catalog/build.rs \
       --replace-fail '&[ ' '&["."'
+
+    # ethnum < 1.5.3 fails to build with newer rustc, where TryFromIntError is
+    # no longer zero-sized
+    patch -p1 -d "$cargoDepsCopy/source-registry-0/ethnum-1.3.0" < ${
+      fetchpatch2 {
+        name = "ethnum-tryfrominterror-size.patch";
+        url = "https://github.com/nlordell/ethnum-rs/commit/87e3457c095c98fcac554548ee80f56e0cfb80ae.patch?full_index=1";
+        hash = "sha256-xG3RQg2vF+XW9IiYWaNyOF39WipSeoZGrygsOJ3XgIs=";
+      }
+    }
   '';
 
   env = {
