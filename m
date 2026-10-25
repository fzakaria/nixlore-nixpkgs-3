From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.pytest-scim2-server: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 25 Oct 2026 06:39:23 +0000
Message-ID: <578642.patch.44189da43249@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/44189da43249c6e2d7d1509275cf7e6e9635b561
X-GitHub-Login: K900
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
 
