From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] hum
Date: Wed, 30 May 2018 17:07:40 +0000
Message-ID: <41264.patch.19017fdde8a3@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/19017fdde8a3609e01aa4744bf37fa52bbf2578b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/networking/ns3/default.nix       |  3 +--
 pkgs/top-level/all-packages.nix                        | 10 +++-------
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
index 4d5355341eaf..9de44f989e00 100644
--- a/pkgs/development/libraries/science/networking/ns3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns3/default.nix
@@ -56,8 +56,7 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional withManual [ dia tetex ghostscript texlive.combined.scheme-medium ];
 
   propagatedBuildInputs = [
-    stdenv.cc
-    # gcc6
+    # stdenv.cc ?
     pythonEnv
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3d5f4d5d57b..8c44d43c3d8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21720,13 +21720,9 @@ with pkgs;
   megam = callPackage ../applications/science/misc/megam { };
 
   ns-3 = callPackage ../development/libraries/science/networking/ns3 {
-    # generates
-#/nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/ext/hash_map:60:10: fatal error: 'backward_warning.h' file not found
-##include "backward_warning.h"
-#         ^~~~~~~~~~~~~~~~~~~~
-    stdenv = llvmPackages.libcxxStdenv; # fails
-
-       # stdenv = clangStdenv;
+    # can't find pyembed with it
+    # stdenv = llvmPackages.libcxxStdenv; # fails
+    # stdenv = clangStdenv;
   };
 
   root = callPackage ../applications/science/misc/root {
