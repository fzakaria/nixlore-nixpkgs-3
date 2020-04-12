From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] stdenv: add experimental __structuredAttrs option
Date: Sun, 12 Apr 2020 00:44:15 +0000
Message-ID: <85042.patch.6b97cdb5dea1@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/6b97cdb5dea1544708cc25a880c0e9dbeef720d4
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this stage, this doesn't yet really work at all, because a lot of
code in stdenv's setup scripts assumes the old API.  In the following
series of commits, we'll develop support so it's usable.
---
 pkgs/stdenv/generic/default-builder.sh  | 4 ++++
 pkgs/stdenv/generic/make-derivation.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/stdenv/generic/default-builder.sh b/pkgs/stdenv/generic/default-builder.sh
index 273fc55c7552..0e555b81023f 100644
--- a/pkgs/stdenv/generic/default-builder.sh
+++ b/pkgs/stdenv/generic/default-builder.sh
@@ -1,2 +1,6 @@
+if [ -e .attrs.sh ]; then
+    . .attrs.sh
+fi
+
 source $stdenv/setup
 genericBuild
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a11b280b047e..add0b90d1017 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -88,6 +88,9 @@ in rec {
 
     , patches ? []
 
+    # Experimental; enable only if prepared to debug.
+    , __structuredAttrs ? false
+
     , ... } @ attrs:
 
     let
@@ -210,6 +213,7 @@ in rec {
 
           userHook = config.stdenv.userHook or null;
           __ignoreNulls = true;
+          inherit __structuredAttrs;
 
           inherit strictDeps;
 
