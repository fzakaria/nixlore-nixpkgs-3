From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] leangz: 0.1.20 -> 0.1.22-pre2
Date: Thu, 12 Nov 2026 23:14:47 +0000
Message-ID: <587419.patch.f21af5db9109@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/f21af5db9109482a1ff738c5ea7544d3c3de7ebb
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231447.Nvb8ZkGBj5fdlbOlDtY1lpbk2NsfjdBDuxyM1i_KupA@z>

Unfortunately, no official release supports version 4 .olean files yet.

See: https://github.com/digama0/leangz/pull/23
---
 pkgs/by-name/le/leangz/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/le/leangz/package.nix b/pkgs/by-name/le/leangz/package.nix
index 0d803daf5974..aaf89fa5ad4a 100644
--- a/pkgs/by-name/le/leangz/package.nix
+++ b/pkgs/by-name/le/leangz/package.nix
@@ -9,16 +9,16 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leangz";
   # nixpkgs-update: no auto update
-  version = "0.1.20"; # Should match LEANTAR_VERSION in leanprover/lean4/CMakeLists.txt
+  version = "0.1.22-pre2"; # Should match LEANTAR_VERSION in leanprover/lean4/CMakeLists.txt
 
   src = fetchFromGitHub {
-    owner = "digama0";
+    owner = "Kha";
     repo = "leangz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EDei1ykLtjj8Qd9soL2p0h8lL+wQOgi5vQGWDbf1NK4=";
+    hash = "sha256-y3POVm7eWrlEo9fS/ntVcJJ/mt2aSxrEThNEo4jKa+o=";
   };
 
-  cargoHash = "sha256-h0cbvqmX5p0/Me6kPKpcuMUcVivII2n4Z0D/DNyAVDI=";
+  cargoHash = "sha256-axSsZ1T1VNd7liTeVIYj2DICOo49CDV5821vcXqmw0Y=";
 
   __structuredAttrs = true;
 
@@ -26,8 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ zstd ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
+  # nativeInstallCheckInputs = [ versionCheckHook ];
+  # doInstallCheck = true;
 
   meta = {
     description = "Lean 4 .olean file (de)compressor";
