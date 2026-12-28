From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.orjson: substituteInPlace -> pythonRelaxBuildSystem for flit_core
Date: Mon, 28 Dec 2026 03:20:22 +0000
Message-ID: <608326.patch.5ab545be0255@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/5ab545be025567a185c5257aa48ad0cbebf2db2a
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032022.YwI7z0eOWNnmi5lNBiTAikBqt1kcPn_VZXlhEYNFIGo@z>

---
 pkgs/development/python-modules/orjson/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 6d8845adb7bf..07df0c949dd7 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -35,11 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/recipe/orjson-shim";
 
-  postPatch = ''
-    ls -al
-    substituteInPlace pyproject.toml \
-      --replace-fail 'flit_core>=3.4,<4' flit_core
-  '';
+  pythonRelaxBuildSystem = [ "flit_core" ];
 
   build-system = [ flit-core ];
 
