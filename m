From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.pytest-scim2-server: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:17 +0000
Message-ID: <608326.patch.44189da43249@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/44189da43249c6e2d7d1509275cf7e6e9635b561
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-scim2-server/default.nix           | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-scim2-server/default.nix b/pkgs/development/python-modules/pytest-scim2-server/default.nix
index 73ab9b8f5601..599cb37c373e 100644
--- a/pkgs/development/python-modules/pytest-scim2-server/default.nix
+++ b/pkgs/development/python-modules/pytest-scim2-server/default.nix
@@ -25,10 +25,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-GKIFGuqPeTI6tMo5o08i/twkke95A9YVcNkcymRgGK8=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.12.13,<0.13.0' 'uv_build'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
