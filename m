From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] smoked-salmon: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 27 Dec 2026 04:26:56 +0000
Message-ID: <607904.patch.06197c288660@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/06197c288660b021167ccc6f651504bc35562b10
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smoked-salmon/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
index f2fff114e03d..14df5b509962 100644
--- a/pkgs/by-name/sm/smoked-salmon/package.nix
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -32,10 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # Upstream tends to use very narrow version constraints
   pythonRelaxDeps = true;
 
-  # `build-system` requirements are seemingly not covered by pythonRelaxDeps
-  postPatch = ''
-    sed -i 's/requires = \["uv_build.*"\]/requires = ["uv_build"]/' pyproject.toml
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = with python3Packages; [ uv-build ];
 
