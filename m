From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.pytest-bdd: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:18 +0000
Message-ID: <578642.patch.52df1d94694c@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/52df1d94694c48a8204e194c43f5240443b15c8c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-bdd/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-bdd/default.nix b/pkgs/development/python-modules/pytest-bdd/default.nix
index 67be1a65a5f3..8adb53059623 100644
--- a/pkgs/development/python-modules/pytest-bdd/default.nix
+++ b/pkgs/development/python-modules/pytest-bdd/default.nix
@@ -25,10 +25,7 @@ buildPythonPackage rec {
     hash = "sha256-/Pl3xaomdl5CnvWLZVT0NOgocDuzpeI1jJBQO9i2G5A=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.12.13,<0.13.0' uv_build
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
