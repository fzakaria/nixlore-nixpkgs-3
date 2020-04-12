From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] stdenv: __structuredAttrs is now often usable!
Date: Sun, 12 Apr 2020 00:44:33 +0000
Message-ID: <85042.patch.0fa109d39916@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/0fa109d39916216c13a880385337490082716eed
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, I believe that for the majority of simple packages,
enabling it will Just Work, with no further effort.

That's based on taking a random sample of simple packages, building
with and without, and carefully comparing the build logs.  (With a
tool to normalize out boring differences.)  In the sample, all built
successfully, and ~90% had no differences detectable in the build log.

For that sample, a "simple package" was defined as one where (a) the
expression directly calls `stdenv.mkDerivation`, not another
abstraction; and (b) the file is <=30 lines long, which puts it in
the smallest 30% or so of such packages.
---
 pkgs/stdenv/generic/make-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index add0b90d1017..4d3891680d96 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -88,7 +88,8 @@ in rec {
 
     , patches ? []
 
-    # Experimental; enable only if prepared to debug.
+    # Experimental.  For simple packages mostly just works,
+    # but for anything complex, be prepared to debug if enabling.
     , __structuredAttrs ? false
 
     , ... } @ attrs:
