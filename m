From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] commitizen: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:29 +0000
Message-ID: <607736.patch.3ae82c7252c3@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/3ae82c7252c3cb6e3f1456f1a2e5c2c19043c2f3
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 8d5180c74875..101bce4227b6 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -22,10 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-8s9Z88zUdcrJttryfy1JsTwkd5PhWDcbgsZnKCQL4ok=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build >= 0.9.17, < 0.14" "uv-build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = with python3Packages; [ uv-build ];
 
