From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] gitlabform: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:42 +0000
Message-ID: <604439.patch.a355d2160d5a@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/a355d2160d5a267c8936964ba3a5c4a4ef4d3b9c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlabform/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/gitlabform/package.nix b/pkgs/by-name/gi/gitlabform/package.nix
index b0733a595858..ee9a9a30ce45 100644
--- a/pkgs/by-name/gi/gitlabform/package.nix
+++ b/pkgs/by-name/gi/gitlabform/package.nix
@@ -18,10 +18,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-VOy2iDUOAzmiHMrMRDQGcgbBeBx4VdoCey8JgmhvIaE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'requires = ["hatchling==1.33.0"]' 'requires = ["hatchling"]'
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [
     python3Packages.hatchling
