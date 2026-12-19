From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antiword: add updateScript
Date: Sat, 19 Dec 2026 21:56:24 +0000
Message-ID: <604817.patch.9eaca164ceff@nixpkgs.nixlore.dev>
In-Reply-To: <604817@nixpkgs.nixlore.dev>
References: <604817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604817/commits/9eaca164ceff7557f8248cb8112584e7f66e4cdd
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/an/antiword/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/an/antiword/package.nix b/pkgs/by-name/an/antiword/package.nix
index d323e06acc95..7d027a372d87 100644
--- a/pkgs/by-name/an/antiword/package.nix
+++ b/pkgs/by-name/an/antiword/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  nix-update-script,
   stdenv,
 }:
 
@@ -23,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installTargets = [ "global_install" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/grobian/antiword";
     description = "Convert MS Word documents to plain text or PostScript";
