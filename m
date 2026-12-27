From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] spirv-tools: enable strictDeps
Date: Sun, 27 Dec 2026 00:45:55 +0000
Message-ID: <607833.patch.6a2f6504dfeb@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/6a2f6504dfebc444b9d81d4083bff63e6e611686
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add bashNonInteractive for spirv-lesspipe.sh
---
 pkgs/by-name/sp/spirv-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index a6b07b851e66..5264b8876586 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -8,6 +8,7 @@
   ctestCheckHook,
   gtest,
   python3,
+  bashNonInteractive,
   re2,
   spirv-headers,
 }:
@@ -62,10 +63,14 @@ stdenv.mkDerivation (finalAttrs: {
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
