From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/68] jags: 4.3.2 -> 5.0.2
Date: Sat, 05 Dec 2026 20:28:19 +0000
Message-ID: <598093.patch.d954cd289be1@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/d954cd289be1a15a3915979101712b77c259ce86
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202819.o26fYpEGzlGlFX1HdT6KSEh7to2mPia4Uja0bI6lVmY@z>

---
 pkgs/by-name/ja/jags/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ja/jags/package.nix b/pkgs/by-name/ja/jags/package.nix
index 23e27b6e4c88..bc6cffed2e7d 100644
--- a/pkgs/by-name/ja/jags/package.nix
+++ b/pkgs/by-name/ja/jags/package.nix
@@ -5,29 +5,28 @@
   gfortran,
   blas,
   lapack,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "JAGS";
-  version = "4.3.2";
+  version = "5.0.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/mcmc-jags/JAGS-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-hx9VavQDp8LOag8C8Vz4WlcnY+CT0mZY66xVxKtHL8g=";
+    sha256 = "sha256-gBQ+I/xv7KAdTM5ED9j2qoZaAzM+02uvngzjCo+eOuo=";
   };
 
-  nativeBuildInputs = [ gfortran ];
+  nativeBuildInputs = [
+    gfortran
+    pkg-config
+  ];
 
   buildInputs = [
     blas
     lapack
   ];
 
-  configureFlags = [
-    "--with-blas=-lblas"
-    "--with-lapack=-llapack"
-  ];
-
   meta = {
     description = "Just Another Gibbs Sampler";
     mainProgram = "jags";
