From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cp2k: use default libxc
Date: Wed, 16 Dec 2026 19:43:56 +0000
Message-ID: <603378.patch.f0bd484c3af5@nixpkgs.nixlore.dev>
In-Reply-To: <603378@nixpkgs.nixlore.dev>
References: <603378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603378/commits/f0bd484c3af517f294c0684d8e77e9dd326c71f4
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216194356.9L0zPu0MwrWOf6zqpCdGJa8mu_Id07KLu-uaXJEtpfo@z>

---
 pkgs/by-name/cp/cp2k/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index ed43acdc0193..f9182c0db7e7 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -13,7 +13,7 @@
   fftw,
   libint,
   libvori,
-  libxc_7,
+  libxc,
   dftd4,
   simple-dftd3,
   tblite,
@@ -134,7 +134,6 @@ let
         });
 
     sirius = sirius.override {
-      libxc = libxc_7;
       inherit (self)
         mctc-lib
         toml-f
@@ -199,7 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsl
     libint
     libvori
-    libxc_7
+    libxc
     libxsmm
     mpi
     spglib
