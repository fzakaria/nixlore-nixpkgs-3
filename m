From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvaf: 24.0.2 -> 24.0.3
Date: Wed, 30 Dec 2026 18:30:16 +0000
Message-ID: <609526.patch.caaa0710f4bf@nixpkgs.nixlore.dev>
In-Reply-To: <609526@nixpkgs.nixlore.dev>
References: <609526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609526/commits/caaa0710f4bf935abfa17cc38cd43c42ce200c2b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/op/openvaf/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvaf/package.nix b/pkgs/by-name/op/openvaf/package.nix
index 82801879b972..fbce0df2ad46 100644
--- a/pkgs/by-name/op/openvaf/package.nix
+++ b/pkgs/by-name/op/openvaf/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   llvmPackages_22,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -11,17 +12,17 @@ let
 in
 rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (finalAttrs: {
   pname = "openvaf";
-  version = "24.0.2";
+  version = "24.0.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "OpenVAF";
     repo = "OpenVAF-Reloaded";
     rev = "v${finalAttrs.version}mob";
-    hash = "sha256-XTfi2hxPLT3tWdudrKOJ5VnvyUTfACirMgItmxJ9yjo=";
+    hash = "sha256-LA2qzz7Vuk1h/beqnvpyiJ4TOG8PQnd4sNbEi/VGTPY=";
   };
 
-  cargoHash = "sha256-+jvaiBCmjd3RrlES+Sc1SskEMOtO1ykOdInMTH/Gazo=";
+  cargoHash = "sha256-YTNeQygrwyyqawvqWUNKeHS4qX2HKoy36spVNSeDe0w=";
 
   nativeBuildInputs = [
     llvmPackages.llvm
@@ -41,6 +42,10 @@ rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (final
     "openvaf-driver"
   ];
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   # This is required or else nothing will build
   hardeningDisable = [
     "pic"
