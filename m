From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mni_autoreg: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:40:55 +0000
Message-ID: <605543.patch.ed5681916eea@nixpkgs.nixlore.dev>
In-Reply-To: <605543@nixpkgs.nixlore.dev>
References: <605543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605543/commits/ed5681916eea36d1e6cb35fc407338f0ac2d8c10
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/mn/mni_autoreg/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mn/mni_autoreg/package.nix b/pkgs/by-name/mn/mni_autoreg/package.nix
index fe1b40ba90b1..ebfcda0562be 100644
--- a/pkgs/by-name/mn/mni_autoreg/package.nix
+++ b/pkgs/by-name/mn/mni_autoreg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   makeWrapper,
   perlPackages,
@@ -19,11 +20,16 @@ stdenv.mkDerivation {
     hash = "sha256-tKCDrIHlkArF5Xv6NlSkvmNMIMDsxEf5O3ATzm6DabQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     cmake
     makeWrapper
   ];
-  buildInputs = [ libminc ];
+  buildInputs = [
+    bashNonInteractive # Shebang of make_model
+    libminc
+  ];
   propagatedBuildInputs = with perlPackages; [
     perl
     GetoptTabular
