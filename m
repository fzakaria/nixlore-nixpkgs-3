From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtkWithQt4: remove package
Date: Fri, 20 Mar 2020 20:29:52 +0000
Message-ID: <83025.patch.38a0a8a4bef3@nixpkgs.nixlore.dev>
In-Reply-To: <83025@nixpkgs.nixlore.dev>
References: <83025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83025/commits/38a0a8a4bef3185cef4dbf462eb7af479b68f2c2
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- for #33248 (Qt4 deprecation)
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 901313d8e632..7a4b4e0e7424 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14811,8 +14811,6 @@ in
     });
   };
 
-  vtkWithQt4 = vtk.override { qtLib = qt4; };
-
   vxl = callPackage ../development/libraries/vxl {
     libpng = libpng12;
     stdenv = gcc6Stdenv; # upstream code incompatible with gcc7
