From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termscp: 1.2.2 -> 1.2.3
Date: Sat, 19 Dec 2026 00:56:39 +0000
Message-ID: <604465.patch.4e44f447cddb@nixpkgs.nixlore.dev>
In-Reply-To: <604465@nixpkgs.nixlore.dev>
References: <604465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604465/commits/4e44f447cddbb178ae0530500d56226bac62aa24
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termscp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
index 70326f3f9bc0..2f731462c29a 100644
--- a/pkgs/by-name/te/termscp/package.nix
+++ b/pkgs/by-name/te/termscp/package.nix
@@ -5,24 +5,27 @@
   fetchFromGitHub,
   openssl,
   pkg-config,
-  rustPlatform,
+  rustPackages_1_100,
   samba,
   versionCheckHook,
   nix-update-script,
 }:
 
+let
+  inherit (rustPackages_1_100) rustPlatform;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "termscp";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "veeso";
     repo = "termscp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xH1ZWD3tl7e0bBgoTdbyQ5bHEzao2D3nNPEo3Qlp1ac=";
+    hash = "sha256-6lSoQbq++X1EQhgD1OEWasDzvBU3DFGOsmXvmihrCAo=";
   };
 
-  cargoHash = "sha256-xlIms/5NaxZjzPU76Ovln/XCtL9cFZFbjeiEceL8q0U=";
+  cargoHash = "sha256-6jEMEuEHpMA0kFXRWj/8g6rOiHIg9jSCRZAa7GFMwqA=";
 
   nativeBuildInputs = [ pkg-config ];
 
