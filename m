From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] mutmut: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sat, 26 Dec 2026 19:33:37 +0000
Message-ID: <607736.patch.01cc9dce2997@nixpkgs.nixlore.dev>
In-Reply-To: <607736@nixpkgs.nixlore.dev>
References: <607736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607736/commits/01cc9dce2997c55c5255ceb33716f3b8eefcc7a5
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutmut/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index 5d6c9c393289..09fbf3bd107f 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -16,10 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-D+0lsjtao9Sq/LbXykfvOxs0ppscyJczPaIYlcMRQBI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail \
-      'uv_build>=0.12.3,<1' 'uv_build'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ python3Packages.uv-build ];
 
