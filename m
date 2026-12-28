From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.scim2-tester: substituteInPlace -> pythonRelaxBuildSystem for uv_build
Date: Mon, 28 Dec 2026 03:20:32 +0000
Message-ID: <608326.patch.2ba49855326d@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/2ba49855326dddd115290cc253dbb38234978b56
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scim2-tester/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index 0f2d1b1c6329..47b51b11ad49 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -23,10 +23,7 @@ buildPythonPackage rec {
     hash = "sha256-xg3TJTQa/ozrkeYC503SoJ5Ag0Snqzu6/bpQnAKYCx8=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.12.13,<0.14.0' 'uv_build'
-  '';
+  pythonRelaxBuildSystem = [ "uv_build" ];
 
   build-system = [ uv-build ];
 
