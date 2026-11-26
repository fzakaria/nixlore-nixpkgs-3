From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] tree-form-tags: enable strictDeps, structuredAttrs
Date: Thu, 26 Nov 2026 14:40:30 +0000
Message-ID: <593662.patch.0834d68fba7f@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/0834d68fba7f043478a19673cd6e8a8ee1e02247
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144030.cT5qaeKq3sh0A_kmMpGmOcpBNJEAjpuNYilmtDVQvcw@z>

---
 pkgs/by-name/tr/tree-from-tags/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tr/tree-from-tags/package.nix b/pkgs/by-name/tr/tree-from-tags/package.nix
index eb571a41ddf4..7cb32f6acb32 100644
--- a/pkgs/by-name/tr/tree-from-tags/package.nix
+++ b/pkgs/by-name/tr/tree-from-tags/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   bundlerEnv,
+  bashNonInteractive,
   ruby,
   fetchFromGitHub,
 }:
@@ -25,10 +26,13 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
+    bashNonInteractive
     gems
     ruby
   ];
 
+  strictDeps = true;
+
   installPhase = ''
     mkdir -p $out/{bin,share}
     cp tree-from-tags.rb $out/share/
@@ -41,6 +45,8 @@ stdenv.mkDerivation {
     chmod +x $bin
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Create file hierarchies from media tags";
     homepage = "https://www.emacswiki.org/emacs/Bongo";
