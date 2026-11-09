From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-chain: fix build
Date: Mon, 09 Nov 2026 19:03:53 +0000
Message-ID: <585644.patch.50672292385f@nixpkgs.nixlore.dev>
In-Reply-To: <585644@nixpkgs.nixlore.dev>
References: <585644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585644/commits/50672292385f519a29d9bff4a57f1561b65cdaea
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Sonnet 5.5)
---
 pkgs/by-name/gi/git-chain/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 6647ed36cc65..0b57b328bb98 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -3,9 +3,11 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  libgit2,
   zlib,
   openssl,
   git,
+  bash,
   nix-update-script,
   stdenv, # for meta.broken
 }:
@@ -32,10 +34,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    libgit2
     zlib
     openssl
   ];
 
+  postPatch = ''
+    substituteInPlace tests/pr.rs \
+      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}'
+  '';
+
   nativeCheckInputs = [ git ];
 
   passthru.updateScript = nix-update-script { };
