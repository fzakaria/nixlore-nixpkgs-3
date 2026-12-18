From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.anthropic: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:45 +0000
Message-ID: <604439.patch.a34e1bdfc76f@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/a34e1bdfc76f2f8bf8d2e32812bc2ced4f75ac6c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anthropic/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 3131abcb5543..25e4d687cd34 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -52,10 +52,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ihwLKg5jUaN7v5DPqUcPV4C/hsiafqRcyl0w6KxuJRA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'hatchling==' 'hatchling>='
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [
     hatchling
