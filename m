From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] petsc: restore previous hypre configuration
Date: Tue, 22 Dec 2026 14:24:29 +0000
Message-ID: <605994.patch.9cd0f5c159e5@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/9cd0f5c159e5f2491fa929db015e0b38cd47d919
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142429.QO3Ccer2aThZEXUc5cdpfJy5lV387ziMhJFrXfQIH4Y@z>

Leave the handling of hypre with complex scalars unchanged from before
the 3.26.2 update. This will be addressed separately.
---
 pkgs/by-name/pe/petsc/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index fed479af3a09..f74112aceca3 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -31,8 +31,7 @@
   withPtScotch ? withCommonDeps && mpiSupport,
   withMumps ? withCommonDeps,
   withP4est ? withFullDeps,
-  # hypre in nixpkgs is built for real scalars only
-  withHypre ? withCommonDeps && mpiSupport && (scalarType == "real"),
+  withHypre ? withCommonDeps && mpiSupport,
   withFftw ? withCommonDeps,
   withSuperLu ? withCommonDeps,
   withSuperLuDist ? withCommonDeps && mpiSupport,
@@ -70,7 +69,7 @@ assert withParmetis -> (withMetis && mpiSupport);
 assert withPtScotch -> (mpiSupport && withZlib);
 assert withScalapack -> mpiSupport;
 assert (withMumps && mpiSupport) -> withScalapack;
-assert withHypre -> (mpiSupport && scalarType == "real");
+assert withHypre -> mpiSupport;
 assert withSuperLuDist -> mpiSupport;
 
 let
