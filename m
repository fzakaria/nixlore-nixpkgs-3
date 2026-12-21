From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mafft: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:44:06 +0000
Message-ID: <605545.patch.880a949cf25f@nixpkgs.nixlore.dev>
In-Reply-To: <605545@nixpkgs.nixlore.dev>
References: <605545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605545/commits/880a949cf25f50fb8a00cbc4dfb2c7ed797284fb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/mafft/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/mafft/package.nix b/pkgs/by-name/ma/mafft/package.nix
index f4ef9ab1bcee..394351954ea0 100644
--- a/pkgs/by-name/ma/mafft/package.nix
+++ b/pkgs/by-name/ma/mafft/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   fetchpatch,
+  bashNonInteractive,
   runCommand,
   mafft,
 }:
@@ -18,6 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VNe00r12qEkLEbpZdJCe5xZ73JA3uAmuAeG+eSeRDI0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/mafft
+  buildInputs = [ bashNonInteractive ];
+
   patches = [
     (fetchpatch {
       name = "reduce-extern-symbols-alpine-compat";
