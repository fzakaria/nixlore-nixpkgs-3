From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.meteorjson-orjson: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:38:47 +0000
Message-ID: <578642.patch.fc15f9db9f68@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/fc15f9db9f68e846b8636cfdd72fce7d62d37702
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/meteorjson-orjson/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/meteorjson-orjson/default.nix b/pkgs/development/python-modules/meteorjson-orjson/default.nix
index 59a55720092f..b61dbc14b43a 100644
--- a/pkgs/development/python-modules/meteorjson-orjson/default.nix
+++ b/pkgs/development/python-modules/meteorjson-orjson/default.nix
@@ -12,10 +12,7 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/orjson-compat";
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.13.13,<0.14' uv_build
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   nativeBuildInputs = [
     pyprojectVersionPatchHook
