From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] proselint: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:39 +0000
Message-ID: <607736.patch.90f4c6000879@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/90f4c6000879e71019102b64776f3c38b24c3cd8
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proselint/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proselint/package.nix b/pkgs/by-name/pr/proselint/package.nix
index 538ad8b0500d..e97c378f1bc4 100644
--- a/pkgs/by-name/pr/proselint/package.nix
+++ b/pkgs/by-name/pr/proselint/package.nix
@@ -17,10 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-Oj5WY+YcngcaVjDq2xcnTeyvO7HnAhKdNE+h4fFa6zA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "uv_build>=0.7.22,<0.8.0" uv_build
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ python3Packages.uv-build ];
 
