From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.async-geotiff: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:54 +0000
Message-ID: <607736.patch.8df1fd1fcb44@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/8df1fd1fcb446dde875b820483110f6acd9d8e3a
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-geotiff/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/async-geotiff/default.nix b/pkgs/development/python-modules/async-geotiff/default.nix
index 9d7fc811c8ca..7d947606c462 100644
--- a/pkgs/development/python-modules/async-geotiff/default.nix
+++ b/pkgs/development/python-modules/async-geotiff/default.nix
@@ -31,9 +31,7 @@ buildPythonPackage (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.8.8,<0.12.0" "uv_build>=0.8.8"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
