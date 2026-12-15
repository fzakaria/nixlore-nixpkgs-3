From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pappl: fix CVE-2026-144438
Date: Tue, 15 Dec 2026 07:26:11 +0000
Message-ID: <602664.patch.47659b83ead4@nixpkgs.nixlore.dev>
In-Reply-To: <602664@nixpkgs.nixlore.dev>
References: <602664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602664/commits/47659b83ead41221b48847690afa0e644da339ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I0991d2216ea4752429840d67b22622a96a6a6964
(cherry picked from commit de5663da87ecabf4415513bb5d98e1a479f658e2)
---
 pkgs/by-name/pa/pappl/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pappl/package.nix b/pkgs/by-name/pa/pappl/package.nix
index 5a07feaf2004..15a94b57ac54 100644
--- a/pkgs/by-name/pa/pappl/package.nix
+++ b/pkgs/by-name/pa/pappl/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   avahi,
   cups,
   gnutls,
@@ -13,7 +14,6 @@
   pam,
   zlib,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "pappl";
   version = "1.4.13";
@@ -25,6 +25,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ph3QiyVphcv6FRLXZ2uTXelOmzxDLtHGGYcJaDFNxiI=";
   };
 
+  patches = [
+    # <https://github.com/NixOS/nixpkgs/issues/599327>
+    (fetchpatch {
+      name = "CVE-2026-144438.patch";
+      url = "https://github.com/michaelrsweet/pappl/commit/3f647f7cadb59083d714d122182ca52da4165d18.patch";
+      includes = [ "pappl/job-filter.c" ];
+      hash = "sha256-wkfsCJoFc5RRZMHpl4i59tgsqjHyX3vrOyKcV1A8Kyo=";
+    })
+
+    # Required for images without resolution metadata.
+    (fetchpatch {
+      name = "pappl-nonzero-ppi.patch";
+      url = "https://github.com/michaelrsweet/pappl/commit/ecd8285d899c54766e35b2ae9a98a38c05e3ba2a.patch";
+      hash = "sha256-ujXgWd+J7TYoR9V/Hf3aSM6CoyVNHSpozy8yXe8v9nA=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
@@ -68,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/michaelrsweet/pappl";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux; # should also work for darwin, but requires additional work
+    # FIXME: The upstream CVE fix requires long to be wider than int.
+    broken = stdenv.hostPlatform.is32bit;
     maintainers = [ lib.maintainers.NotAShelf ];
   };
 })
