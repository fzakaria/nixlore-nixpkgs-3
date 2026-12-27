From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] python3Packages.okokscale: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:40 +0000
Message-ID: <607828.patch.ed1f31c2064a@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/ed1f31c2064a05064e05e66420731960c5df06a9
X-GitHub-Login: bengsparks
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
