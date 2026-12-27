From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] nemorosa: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 27 Dec 2026 04:26:50 +0000
Message-ID: <607904.patch.6fe44345b43f@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/6fe44345b43f375904caecdb03776050dd03eefa
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nemorosa/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nemorosa/package.nix b/pkgs/by-name/ne/nemorosa/package.nix
index a1030892425d..e51c1bdc6b8a 100644
--- a/pkgs/by-name/ne/nemorosa/package.nix
+++ b/pkgs/by-name/ne/nemorosa/package.nix
@@ -20,9 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = true;
 
   # `build-system` requirements are seemingly not covered by pythonRelaxDeps
-  postPatch = ''
-    sed -i 's/requires = \["uv_build.*"\]/requires = ["uv_build"]/' pyproject.toml
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = with python3Packages; [ uv-build ];
 
