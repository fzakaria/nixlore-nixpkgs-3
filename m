From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.cryptography-vectors: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:06 +0000
Message-ID: <607736.patch.2ebad59a4074@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/2ebad59a4074628c82c3350022f27ef73937000b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/vectors.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
index 345c0a3da589..df896d6e6a61 100644
--- a/pkgs/development/python-modules/cryptography/vectors.nix
+++ b/pkgs/development/python-modules/cryptography/vectors.nix
@@ -13,10 +13,7 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/vectors";
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.7.19,<0.13.0' uv_build
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
