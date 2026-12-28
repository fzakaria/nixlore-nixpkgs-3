From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.storage3: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:40 +0000
Message-ID: <608326.patch.3f0313d37ac8@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/3f0313d37ac8ec4322885721e8ce968a6d8eb733
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/storage3/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/storage3/default.nix b/pkgs/development/python-modules/storage3/default.nix
index e901fe0a5379..32a0ed36a423 100644
--- a/pkgs/development/python-modules/storage3/default.nix
+++ b/pkgs/development/python-modules/storage3/default.nix
@@ -39,10 +39,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ httpx.optional-dependencies.http2;
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   nativeCheckInputs = [
     pytestCheckHook
