From: "Joao Sa" <me@joaosa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vopono: 1.0.1 -> 1.0.2
Date: Sun, 27 Dec 2026 11:45:59 +0000
Message-ID: <608015.patch.c87b359df7a8@nixpkgs.nixlore.dev>
In-Reply-To: <608015@nixpkgs.nixlore.dev>
References: <608015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608015/commits/c87b359df7a8749459f948e5ce464cf5c44ba16c
X-GitHub-Login: joaomsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jamesmcm/vopono/releases/tag/1.0.2
Assisted-by: pi (GPT-6.2 Sol)
---
 pkgs/by-name/vo/vopono/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/vopono/package.nix b/pkgs/by-name/vo/vopono/package.nix
index 3961641ff9ad..6f2c66927bfc 100644
--- a/pkgs/by-name/vo/vopono/package.nix
+++ b/pkgs/by-name/vo/vopono/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchCrate,
+  nftables,
   rustPlatform,
   pkg-config,
   aws-lc,
@@ -9,14 +10,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vopono";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-hYrA6A0pB8WW+/Q3gaBKBQ4pJp7kNvt+nRh66l14SRg=";
+    hash = "sha256-/zy5VKZO0dptLqM+4kVD3U9p/udgrxw/myjMSBYyDQU=";
   };
 
-  cargoHash = "sha256-vCHYYUXLhVZq09GPEBEtyumgJEMPqDTKuv7HIY65ToM=";
+  cargoHash = "sha256-KZEPvIO64pIqq9fDG+2IJSLyrF8RNgFmVrQM2dGSwno=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -25,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  nativeCheckInputs = [ nftables ];
+
   meta = {
     description = "Run applications through VPN connections in network namespaces";
     homepage = "https://github.com/jamesmcm/vopono";
