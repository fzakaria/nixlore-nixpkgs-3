From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.pyregrws: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:11 +0000
Message-ID: <608326.patch.17b6406eb7c2@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/17b6406eb7c2cbecdf0f5ad47f58be99b7d7cb42
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyregrws/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyregrws/default.nix b/pkgs/development/python-modules/pyregrws/default.nix
index a95eb0cae2d7..89bb35425dac 100644
--- a/pkgs/development/python-modules/pyregrws/default.nix
+++ b/pkgs/development/python-modules/pyregrws/default.nix
@@ -32,10 +32,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-GAiFT8/aGAjClB2qzWoOiZKGRRkkjNAkQivAjw4QwBk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.9.0,<0.10.0' 'uv_build>=0.9.0'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
