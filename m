From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] gitlabform: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:27 +0000
Message-ID: <607828.patch.b1d3e37b96b7@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/b1d3e37b96b725ace3e27b3e2b4a92ea740575a9
X-GitHub-Login: bengsparks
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
