From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mahotas: 1.4.0 -> 1.4.1
Date: Sun, 20 Dec 2015 22:24:48 +0000
Message-ID: <11852.patch.d24b2a2aa28b@nixpkgs.nixlore.dev>
In-Reply-To: <11852@nixpkgs.nixlore.dev>
References: <11852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11852/commits/d24b2a2aa28bace773ceea601c83d4f7740dce68
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new release should fix all errors on 32 bit systems
(reported here:
https://github.com/NixOS/nixpkgs/pull/11699#issuecomment-165410506)
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 112a7f0da867..06e9cf6772f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3271,11 +3271,11 @@ in modules // {
 
   mahotas = buildPythonPackage rec {
     name = "python-mahotas-${version}";
-    version = "1.4.0";
+    version = "1.4.1";
 
     src = pkgs.fetchurl {
       url = "https://github.com/luispedro/mahotas/archive/release-${version}.tar.gz";
-      sha256 = "30c4b979e0d5f4c013860321766a79ffcabe56c1ad9088e5d0c6b36aec5f0415";
+      sha256 = "a684d339a3a4135f6f7161851161174755e9ea643b856b0bb48abd5515041ab6";
     };
 
     buildInputs = with self; [
