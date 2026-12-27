From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] python3Packages.rendercv-fonts: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Sun, 27 Dec 2026 00:29:41 +0000
Message-ID: <607828.patch.05000bbc11d7@nixpkgs.nixlore.dev>
In-Reply-To: <607828@nixpkgs.nixlore.dev>
References: <607828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607828/commits/05000bbc11d7c105ac8644a7e553d6be2ed23ed9
X-GitHub-Login: bengsparks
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
