From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] pythonPackages.mpi4py: Move cython to nativeBuildInputs
Date: Wed, 06 Feb 2019 19:27:03 +0000
Message-ID: <55358.patch.689c107d1e60@nixpkgs.nixlore.dev>
In-Reply-To: <55358@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358/commits/689c107d1e60bc5da4de4ed2b86bf248d216524e
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 104ca81c70a6..52b7d33c8c88 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -52,7 +52,8 @@ buildPythonPackage rec {
   # generated with incompatible cython versions.
   setupPyBuildFlags = [ "--mpicc=${mpi}/bin/mpicc" "build_src --force" ];
 
-  buildInputs = [ cython mpi openssh ];
+  nativeBuildInputs = [ cython ];
+  buildInputs = [ mpi openssh ];
 
   meta = {
     description =
