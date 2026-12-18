From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.my-pv: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:54 +0000
Message-ID: <604439.patch.a2bd1b65cec1@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/a2bd1b65cec131022c9143fb72f819e14e744bfd
X-GitHub-Login: Merded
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
