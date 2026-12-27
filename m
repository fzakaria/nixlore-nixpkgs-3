From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] python3Packages.my-pv: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:39 +0000
Message-ID: <607828.patch.d89ffa0df4a5@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/d89ffa0df4a50dd4f64185944a50c6da4052f539
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/my-pv/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/my-pv/default.nix b/pkgs/development/python-modules/my-pv/default.nix
index 22eb6f753e81..99ad3540032e 100644
--- a/pkgs/development/python-modules/my-pv/default.nix
+++ b/pkgs/development/python-modules/my-pv/default.nix
@@ -24,10 +24,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-gnEnF5escpUfeCPEAA3P76oJoMNunmIshFZER01KU2M=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling>=1.32.4" "hatchling"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   pythonRelaxDeps = [
     "aiohttp"
