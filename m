From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.prowlpy: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:05 +0000
Message-ID: <608326.patch.3d65308aa244@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/3d65308aa2444f43c8d52cb4f5c25339152d684e
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prowlpy/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
index b6416db4fe8d..f3f5c073a22c 100644
--- a/pkgs/development/python-modules/prowlpy/default.nix
+++ b/pkgs/development/python-modules/prowlpy/default.nix
@@ -26,10 +26,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ZJpit2lQxP/bA+XvsK4Chj2H8Fi6NK899iHbvt2r3vk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.13.0,<0.14.0' uv_build
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
