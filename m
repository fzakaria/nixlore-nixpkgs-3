From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter-secure-storage-linux: remove libsecret libgcrypt propagation hack
Date: Sun, 20 Dec 2026 18:47:27 +0000
Message-ID: <605162.patch.9b3a17d91ab3@nixpkgs.nixlore.dev>
In-Reply-To: <605162@nixpkgs.nixlore.dev>
References: <605162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605162/commits/9b3a17d91ab32e43dbc77c6b109568fce257203f
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not needed anymore with the switch of libsecret to gnutls
---
 .../flutter-secure-storage-linux/default.nix       | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
index 237acac96286..2226fd99589b 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
@@ -1,7 +1,5 @@
 {
   stdenv,
-  libgcrypt,
-  libgpg-error,
   libsecret,
   jsoncpp,
 }:
@@ -16,18 +14,6 @@ stdenv.mkDerivation {
   propagatedBuildInputs = [
     libsecret
     jsoncpp
-
-    # hack: these are dependencies of libsecret and ideally shouldn't be here,
-    #       but they're currently required because the derivation that actually
-    #       needs the libsecret headers & cflags is the final flutter app, NOT
-    #       this pub package (because flutter compiles everything at the end instead
-    #       of having intermediate objects like the more traditional workflow
-    #       stdenv is built for). this means that, since libsecret's headers
-    #       depend on libgcrypt & libgpg-error, they _also_ need to be present
-    #       in the final derivation's inputs (and, if they had build inputs
-    #       themselves, we'd also need to add these here, etc. ad infinitum)
-    libgcrypt
-    libgpg-error
   ];
 
   strictDeps = true;
