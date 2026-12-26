From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.e2b-dockerfile-utils: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:22 +0000
Message-ID: <607736.patch.d2c0cab73566@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/d2c0cab73566dad80b6e37a6c57b971aaaff66df
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/e2b-dockerfile-utils/default.nix          | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/e2b-dockerfile-utils/default.nix b/pkgs/development/python-modules/e2b-dockerfile-utils/default.nix
index 95964437963f..e3eabf9c2256 100644
--- a/pkgs/development/python-modules/e2b-dockerfile-utils/default.nix
+++ b/pkgs/development/python-modules/e2b-dockerfile-utils/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/packages/dockerfile-utils-python";
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.13.4,<0.14.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
