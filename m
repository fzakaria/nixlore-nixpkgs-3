From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/development/libraries/opencascade-occt/default.nix
Date: Mon, 11 Feb 2019 12:03:36 +0000
Message-ID: <55561.patch.05bc231b3009@nixpkgs.nixlore.dev>
In-Reply-To: <55561@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561/commits/05bc231b3009de648aad9490b54c2a3a300fcc1b
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: amiloradovsky <miloradovsky@gmail.com>
---
 pkgs/development/libraries/opencascade-occt/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
index 9a59bafa34b1..d57c10b41e95 100644
--- a/pkgs/development/libraries/opencascade-occt/default.nix
+++ b/pkgs/development/libraries/opencascade-occt/default.nix
@@ -24,7 +24,8 @@ in stdenv.mkDerivation {
     sha256 = "0nc9k1nqpj0n99pr7qkva79irmqhh007dffwghiyzs031zhd7i6w";
   };
 
-  buildInputs = [ cmake tcl tk vtk mesa_glu libXext libXmu libXi doxygen ];
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ tcl tk vtk mesa_glu libXext libXmu libXi doxygen ];
 
   enableParallelBuilding = true;
 
