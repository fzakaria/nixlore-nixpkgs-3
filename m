From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] stacks: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:25:16 +0000
Message-ID: <605533.patch.bc6fc9c13549@nixpkgs.nixlore.dev>
In-Reply-To: <605533@nixpkgs.nixlore.dev>
References: <605533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605533/commits/bc6fc9c135493e2bab03d841517f6cd485881532
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/st/stacks/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stacks/package.nix b/pkgs/by-name/st/stacks/package.nix
index 46bed3ec1250..0329aacdea58 100644
--- a/pkgs/by-name/st/stacks/package.nix
+++ b/pkgs/by-name/st/stacks/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   zlib,
 }:
 
@@ -13,7 +14,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ncUeo1bWDrRVewstGohUqvrkkq7Yf5dOAknMCapedlA=";
   };
 
-  buildInputs = [ zlib ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the stacks-* bash scripts
+    zlib
+  ];
 
   meta = {
     description = "Software pipeline for building loci from short-read sequences";
