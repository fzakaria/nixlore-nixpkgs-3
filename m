From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.rendercv-fonts: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:03:56 +0000
Message-ID: <604439.patch.6020deafa875@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/6020deafa87536b9f18e2497058e78e2ed01795d
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rendercv-fonts/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rendercv-fonts/default.nix b/pkgs/development/python-modules/rendercv-fonts/default.nix
index e45be15d7d00..3458b04cdadc 100644
--- a/pkgs/development/python-modules/rendercv-fonts/default.nix
+++ b/pkgs/development/python-modules/rendercv-fonts/default.nix
@@ -21,10 +21,7 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   # pythonRelaxDeps seems not taking effect for the build-system dependencies
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'hatchling==1.26.3' 'hatchling'
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   nativeCheckInputs = [
     pytestCheckHook
