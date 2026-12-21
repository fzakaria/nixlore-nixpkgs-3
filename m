From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] quantum-espresso: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:03:40 +0000
Message-ID: <605556.patch.e397173faa31@nixpkgs.nixlore.dev>
In-Reply-To: <605556@nixpkgs.nixlore.dev>
References: <605556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605556/commits/e397173faa31d2b2066ae1ad6a7e170494d89eff
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/qu/quantum-espresso/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quantum-espresso/package.nix b/pkgs/by-name/qu/quantum-espresso/package.nix
index 29274771c505..442646b83899 100644
--- a/pkgs/by-name/qu/quantum-espresso/package.nix
+++ b/pkgs/by-name/qu/quantum-espresso/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   fetchFromGitHub,
+  bashNonInteractive,
   git,
   cmake,
   gfortran,
@@ -94,14 +95,20 @@ stdenv.mkDerivation rec {
 
   passthru = { inherit mpi; };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gfortran
     git
     pkg-config
-  ];
+  ]
+  # MPI compiler wrappers for FindMPI
+  ++ lib.optional enableMpi mpi;
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the PWgui scripts
     fftw
     blas
     lapack
