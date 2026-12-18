From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.okokscale: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:55 +0000
Message-ID: <604439.patch.339b6a469d74@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/339b6a469d742447cc032985062a52c860fb5692
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/okokscale/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/okokscale/default.nix b/pkgs/development/python-modules/okokscale/default.nix
index a1635f3f847b..1c562a253637 100644
--- a/pkgs/development/python-modules/okokscale/default.nix
+++ b/pkgs/development/python-modules/okokscale/default.nix
@@ -25,10 +25,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-nLPV1vTKWWZ/e19/WWxSDeYdYP42MjhMhN8IzrztigI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling>=1.32.4" "hatchling"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [
     hatch-vcs
