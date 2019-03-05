From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arpack: fix tests on darwin
Date: Tue, 05 Mar 2019 16:45:27 +0000
Message-ID: <56891.patch.70867a92f6d8@nixpkgs.nixlore.dev>
In-Reply-To: <56891@nixpkgs.nixlore.dev>
References: <56891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56891/commits/70867a92f6d8a43f03b03eee93c7eff885a76368
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/arpack/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/arpack/default.nix b/pkgs/development/libraries/science/math/arpack/default.nix
index 8541384e8313..05373cd1cbda 100644
--- a/pkgs/development/libraries/science/math/arpack/default.nix
+++ b/pkgs/development/libraries/science/math/arpack/default.nix
@@ -28,8 +28,11 @@ stdenv.mkDerivation {
     "-DINTERFACE64=${optionalString openblas.blas64 "1"}"
   ];
 
-  preCheck = ''
+  preCheck = if stdenv.isDarwin then ''
+    export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH:`pwd`/lib
+  '' else ''
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:`pwd`/lib
+  '' + ''
     # Prevent tests from using all cores
     export OMP_NUM_THREADS=2
   '';
