From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] siesta: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:03:44 +0000
Message-ID: <605556.patch.719fdd4a781a@nixpkgs.nixlore.dev>
In-Reply-To: <605556@nixpkgs.nixlore.dev>
References: <605556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605556/commits/719fdd4a781a58a0b7e5054025bb250931633f6f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/si/siesta/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/siesta/package.nix b/pkgs/by-name/si/siesta/package.nix
index 2eca0f97e1f5..f7bbaffd8739 100644
--- a/pkgs/by-name/si/siesta/package.nix
+++ b/pkgs/by-name/si/siesta/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   gfortran,
   blas,
   lapack,
@@ -43,14 +44,20 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     ninja
     gfortran
     cmake
     pkg-config
-  ];
+  ]
+  # MPI compiler wrappers for FindMPI
+  ++ lib.optional useMpi mpi;
 
   buildInputs = [
+    bashNonInteractive # Shebang of ionplot.sh
     blas
     lapack
     readline
