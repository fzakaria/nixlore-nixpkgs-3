From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.ida-settings: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:34:34 +0000
Message-ID: <607736.patch.2a9c4e632a1c@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/2a9c4e632a1ca44d122c8df86da818014b72bf5b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ida-settings/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ida-settings/default.nix b/pkgs/development/python-modules/ida-settings/default.nix
index e1cd1875ef5c..7e9caa613d0e 100644
--- a/pkgs/development/python-modules/ida-settings/default.nix
+++ b/pkgs/development/python-modules/ida-settings/default.nix
@@ -19,10 +19,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-GSBMUmkafioskIjGVP78Jl0lhCgY+Yg7bWVG6bjWn8k=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.6,<0.9.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
