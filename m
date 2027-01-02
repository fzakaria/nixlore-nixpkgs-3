From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimalloc: fix darwin build
Date: Sat, 02 Jan 2027 14:01:17 +0000
Message-ID: <610631.patch.e321ab73d30e@nixpkgs.nixlore.dev>
In-Reply-To: <610631@nixpkgs.nixlore.dev>
References: <610631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610631/commits/e321ab73d30ec20c0d4cc4969d0b96cca4088027
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 14.4 SDK marks the malloc_type_* functions as unavailable.
---
 pkgs/by-name/mi/mimalloc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index d36fec25b54b..6431a5d75b75 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  apple-sdk_15,
   cmake,
   ninja,
   secureBuild ? false,
@@ -35,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  # The 14.4 SDK marks the malloc_type_* functions that mimalloc interposes as unavailable.
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
   strictDeps = true;
 
   cmakeFlags = lib.mapAttrsToList lib.cmakeBool {
