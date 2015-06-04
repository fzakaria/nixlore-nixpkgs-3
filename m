From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/43] openblas: add openblasCompat
Date: Thu, 04 Jun 2015 23:05:04 +0000
Message-ID: <8182.patch.a376a68f74ee@nixpkgs.nixlore.dev>
In-Reply-To: <8182@nixpkgs.nixlore.dev>
References: <8182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8182/commits/a376a68f74eebeeee85e5f7a876d14f449623a17
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openblasCompat uses 32-bit integers on all platforms for compatibility
with standard BLAS and LAPACK.
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b54674cb656..076e34b263c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13877,6 +13877,10 @@ let
     liblapack = liblapack_3_5_0;
   };
 
+  # A version of OpenBLAS using 32-bit integers on all platforms for compatibility with
+  # standard BLAS and LAPACK.
+  openblasCompat = openblas.override { blas64 = false; };
+
   mathematica = callPackage ../applications/science/math/mathematica { };
   mathematica9 = callPackage ../applications/science/math/mathematica/9.nix { };
 
