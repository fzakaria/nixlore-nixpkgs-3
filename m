From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.python-code-minimap: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:18 +0000
Message-ID: <608326.patch.1a86643d16f7@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/1a86643d16f7367ec457299ea29d9cf814348acb
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-code-minimap/default.nix         | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-code-minimap/default.nix b/pkgs/development/python-modules/python-code-minimap/default.nix
index 1c80b7cd5bd3..569434ab705d 100644
--- a/pkgs/development/python-modules/python-code-minimap/default.nix
+++ b/pkgs/development/python-modules/python-code-minimap/default.nix
@@ -19,12 +19,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-zp0F5vJPZAp8lBFBOLWYMuAzlerXDa0vM9P3oBtBjGo=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        "uv_build>=0.9.0,<0.10.0" \
-        "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [
     uv-build
