From: "MERCIER Michael" <michael.mercier@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use simpler parallel testing logic
Date: Thu, 28 Jun 2018 09:09:13 +0000
Message-ID: <42721.patch.182c1bcf509e@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721/commits/182c1bcf509e6c13bb4f6f75c7e9fa754a8a1531
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because it is already done in nixpkgs/pkgs/stdenv/generic/setup.sh
---
 pkgs/applications/science/misc/simgrid/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
index 74e947064869..b6cd8c294c1b 100644
--- a/pkgs/applications/science/misc/simgrid/default.nix
+++ b/pkgs/applications/science/misc/simgrid/default.nix
@@ -87,14 +87,8 @@ stdenv.mkDerivation rec {
   checkPhase = ''
     runHook preCheck
 
-    if [ "$enableParallelBuilding" = 1 ]; then
-      if [ ''${NIX_BUILD_CORES:-0} = 0 ]; then
-        NB_CORES="$(nproc)"
-      else
-        NB_CORES="$NIX_BUILD_CORES"
-      fi
-    fi
-    ctest -j $NB_CORES --output-on-failure -E smpi-replay-multiple
+    ctest -j $NIX_BUILD_CORES --output-on-failure -E smpi-replay-multiple
+
     runHook postCheck
   '';
 
