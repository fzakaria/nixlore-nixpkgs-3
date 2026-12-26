From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.githubkit: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:29 +0000
Message-ID: <607736.patch.1cb6bab259bd@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/1cb6bab259bd5c1c26b72205f140ac8889a7c3a8
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/githubkit/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index 84f0b8762ccb..4db51ebf9947 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -32,10 +32,7 @@ let
         "githubkit-schemas"
       ];
 
-      postPatch = ''
-        substituteInPlace pyproject.toml \
-          --replace-fail "uv_build >=0.8.3, <0.12.0" "uv_build"
-      '';
+      pythonRelaxBuildSystem = [ "uv_build" ];
 
       build-system = [ uv-build ];
     };
@@ -86,10 +83,7 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build >=0.8.3, <0.12.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
