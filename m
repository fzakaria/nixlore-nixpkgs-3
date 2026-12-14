From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: 0-unstable-2026-12-03 -> 0-unstable-2026-12-10
Date: Mon, 14 Dec 2026 09:39:57 +0000
Message-ID: <602251.patch.c0affc549510@nixpkgs.nixlore.dev>
In-Reply-To: <602251@nixpkgs.nixlore.dev>
References: <602251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602251/commits/c0affc549510c36ef6c882756914e9990bda1e8a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/df3b84be3b1fad4dc88c12b7bec7a182f66d85c5...2485b9e7dee7fc9664166f2c9bfb4887562eec97
(cherry picked from commit 50758a1c3894993b60d3ce2c2b3d9f90cd5b3c6d)
---
 pkgs/by-name/hy/hydra/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index ebec0c9e97fe..71462c177231 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -27,13 +27,13 @@ let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
   nixComponents = nixVersions.nixComponents_2_35;
 
-  version = "0-unstable-2026-12-03";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "df3b84be3b1fad4dc88c12b7bec7a182f66d85c5";
-    hash = "sha256-2FsMcDzez/GxDLkmWVvynWxlTntfLUavG2OUD8/rf1Y=";
+    rev = "2485b9e7dee7fc9664166f2c9bfb4887562eec97";
+    hash = "sha256-IOWyiJfqYupzZaIsXkbpoJGVQnCg8oIOr5kmVrwCfqs=";
   };
 
   # Which programs each of Hydra's programs runs, as `HYDRA_PROGRAM_<NAME>` variables.
@@ -258,7 +258,7 @@ stdenv.mkDerivation (finalAttrs: {
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) src;
       name = "hydra-${finalAttrs.version}";
-      hash = "sha256-ARCmDCIEPfZhgL2NOHHdRr6x8q8UWAPvMxW1d5TKJ3E=";
+      hash = "sha256-qcB65lpxY64LYLngMuZa81uH9tOmaZ0UlrGfMnoeW2M=";
     };
     nix = nixComponents.nix-cli;
     tests = { inherit (nixosTests) hydra; };
