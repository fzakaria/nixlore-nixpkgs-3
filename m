From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] omp: 19.8.16 -> 19.9.2
Date: Sat, 02 Jan 2027 05:24:51 +0000
Message-ID: <610441.patch.fc02fb20cbb2@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/fc02fb20cbb2ca63291278c76c2f360b2af85500
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 9d0fa73a3f97..d980d23df8bd 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.8.16";
+  version = "19.9.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,12 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sQJl8IEZ7Bs/rUotMwd0juk+rBV9uFafU0F7BxH84Rg=";
+    hash = "sha256-BRBVxNTbClks+Zh5Thhxm+RanTPb3lwHPrQ5pNojdzw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-UsPFmdH7fcV8ic+jDt1r2Om6QUDq3skHAHCMQh7oEes=";
+    hash = "sha256-iHKfEVuqh2+KHv+fux26nRdVG8SzCC54jRWAczqPkcY=";
 
     # Older Cargo cannot read Tern's workspace manifest during vendoring.
     # not conditional on rust version because affects hash
