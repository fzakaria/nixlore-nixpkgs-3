From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.osmnx: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:35:01 +0000
Message-ID: <607736.patch.68fd353c75cf@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/68fd353c75cfecfae7e8456f71e5cb0160a2e019
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osmnx/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/osmnx/default.nix b/pkgs/development/python-modules/osmnx/default.nix
index 7b04bd195b8e..647a5aeefb8c 100644
--- a/pkgs/development/python-modules/osmnx/default.nix
+++ b/pkgs/development/python-modules/osmnx/default.nix
@@ -32,10 +32,7 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build==0.11.*" uv_build
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   dependencies = [
     geopandas
