From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.zmqtt: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:08 +0000
Message-ID: <608326.patch.604b06ee81ab@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/604b06ee81aba98b7a7e65bcefa2ef08ae046e5f
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032008.nkHtBKCdhETPlNoVYlsgqEuX45wwHd97pvjS67uT07w@z>

---
 pkgs/development/python-modules/zmqtt/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zmqtt/default.nix b/pkgs/development/python-modules/zmqtt/default.nix
index e2630a448150..0246a18e4719 100644
--- a/pkgs/development/python-modules/zmqtt/default.nix
+++ b/pkgs/development/python-modules/zmqtt/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-oY6eXogzHQhnhUpy8vq1OieQfeRhOL2XSMvK5HdOGqc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.7,<0.11.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
