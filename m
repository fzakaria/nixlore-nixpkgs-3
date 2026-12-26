From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.marimo: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:44 +0000
Message-ID: <607736.patch.ce17eef3a579@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/ce17eef3a5794c5432cfa7a95e3a2332b4594a9c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marimo/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 216997cb32a6..958e55e368a9 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -41,10 +41,7 @@ buildPythonPackage rec {
     hash = "sha256-k02yzrbCuMmuNRSnoi5rIuz1T6vqC2E4rtGYD48VNv8=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.8.3,<0.13.0' 'uv_build>=0.8.3'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
