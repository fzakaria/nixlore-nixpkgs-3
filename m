From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] Revert "iotop: use makeBinaryWrapper to fix usage in security.wrappers"
Date: Mon, 21 Dec 2026 23:12:20 +0000
Message-ID: <605757.patch.13eaa27cb1c4@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/13eaa27cb1c40a6eb1195ea9da36b5d5fa19a2c9
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 65cd637259ea24a00d08f3d13cc5d4c394ef8b24.
---
 pkgs/by-name/io/iotop/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/io/iotop/package.nix b/pkgs/by-name/io/iotop/package.nix
index e3c81982c868..c82d3138064b 100644
--- a/pkgs/by-name/io/iotop/package.nix
+++ b/pkgs/by-name/io/iotop/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchurl,
-  makeBinaryWrapper,
   python3Packages,
   fetchpatch,
 }:
@@ -23,9 +22,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     })
   ];
 
-  # use the binary wrapper to allow usage in security.wrappers via programs.iotop
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
   build-system = [ python3Packages.setuptools ];
 
   doCheck = false;
