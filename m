From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite2: use build Python for fonttools
Date: Sat, 03 Oct 2026 02:15:36 +0000
Message-ID: <569642.patch.9813cf0ec1c2@nixpkgs.nixlore.dev>
In-Reply-To: <569642@nixpkgs.nixlore.dev>
References: <569642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569642/commits/9813cf0ec1c2120f7dcb1de41ffe03ef5cff91b6
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FontTools runs while building graphite2, so select Python from the build
platform. This fixes cross and static builds and avoids pulling target
Python into native build inputs.
---
 pkgs/development/libraries/silgraphite/graphite2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/silgraphite/graphite2.nix b/pkgs/development/libraries/silgraphite/graphite2.nix
index 929dec5e358e..fe6046ab7370 100644
--- a/pkgs/development/libraries/silgraphite/graphite2.nix
+++ b/pkgs/development/libraries/silgraphite/graphite2.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
+  buildPackages,
   llvmPackages,
-  python3,
   fetchurl,
   pkg-config,
   freetype,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    (python3.withPackages (ps: [ ps.fonttools ]))
+    (buildPackages.python3.withPackages (ps: [ ps.fonttools ]))
     cmake
   ];
   buildInputs = [
