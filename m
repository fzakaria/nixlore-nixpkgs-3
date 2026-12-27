From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.bayesian-optimization: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Sun, 27 Dec 2026 04:27:10 +0000
Message-ID: <607904.patch.c73e158194b2@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/c73e158194b2bef3a5d4e2288307bccedf77707c
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bayesian-optimization/default.nix         | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
index 9bf60c599684..038bb07d2718 100644
--- a/pkgs/development/python-modules/bayesian-optimization/default.nix
+++ b/pkgs/development/python-modules/bayesian-optimization/default.nix
@@ -34,10 +34,7 @@ buildPythonPackage rec {
     hash = "sha256-LaOTjVFWl5IbILBIT66+olzbiuqYeXd0zuHuezLnXoc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.7.21,<0.8.0" "uv_build"
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
