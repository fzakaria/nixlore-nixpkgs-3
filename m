From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.sensecap-lorawan: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:34 +0000
Message-ID: <608326.patch.83b512e30d4d@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/83b512e30d4d989d8818b180646d8b5fe4406b76
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sensecap-lorawan/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sensecap-lorawan/default.nix b/pkgs/development/python-modules/sensecap-lorawan/default.nix
index 5ec2fdc08197..f7104a2289df 100644
--- a/pkgs/development/python-modules/sensecap-lorawan/default.nix
+++ b/pkgs/development/python-modules/sensecap-lorawan/default.nix
@@ -21,10 +21,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-gx3sVhvW2bGkYNcrRbuPgm3YPzXFCaH5+nkeI98YWb8=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.4,<0.9.0" "uv_build>=0.8.4"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
