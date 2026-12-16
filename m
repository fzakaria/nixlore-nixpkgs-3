From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaup-rs: 0.4.33 -> 0.4.35
Date: Wed, 16 Dec 2026 17:10:22 +0000
Message-ID: <603280.patch.d350955f3c2a@nixpkgs.nixlore.dev>
In-Reply-To: <603280@nixpkgs.nixlore.dev>
References: <603280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603280/commits/d350955f3c2ae24cf59d7a2d272a4233e947deaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfaup-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaup-rs/default.nix b/pkgs/development/python-modules/pyfaup-rs/default.nix
index c5648ba6a37f..b7498175673c 100644
--- a/pkgs/development/python-modules/pyfaup-rs/default.nix
+++ b/pkgs/development/python-modules/pyfaup-rs/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaup-rs";
-  version = "0.4.33";
+  version = "0.4.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "faup-rs";
     tag = "pyfaup-rs-v${finalAttrs.version}";
-    hash = "sha256-w/HDAtWhjDadr4SUIizkLy2TG8kxvEnAxVEjYTZ5wRk=";
+    hash = "sha256-wBtxvy2EwTbYo86jM2enFXmOUcx8f0BQ5v5VT29PMvE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-fKYFvsHSLcfHi54pjtTjd0Tybq9iXrzJkczIRW2vCt4=";
+    hash = "sha256-fEw6qeUb4i3v/KgjTdsicxGZrJF/57NmhXa06ayNKr4=";
   };
 
   buildAndTestSubdir = "python";
