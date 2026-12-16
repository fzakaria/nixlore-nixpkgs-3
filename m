From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spirv-tools: enable strictDeps
Date: Wed, 16 Dec 2026 00:11:42 +0000
Message-ID: <603006.patch.c45eeed96e53@nixpkgs.nixlore.dev>
In-Reply-To: <603006@nixpkgs.nixlore.dev>
References: <603006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603006/commits/c45eeed96e5393de668060ae6e6a29971480f035
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add bashNonInteractive for spirv-lesspipe.sh
---
 pkgs/by-name/sp/spirv-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index e59feabbbff5..dbb7ae2e6f78 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -7,6 +7,7 @@
   ctestCheckHook,
   gtest,
   python3,
+  bashNonInteractive,
   re2,
   spirv-headers,
 }:
@@ -55,10 +56,14 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
   nativeCheckInputs = [
     ctestCheckHook
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DSPIRV-Headers_SOURCE_DIR=${spirv-headers}"
     # Avoid blanket -Werror to evade build failures on less
