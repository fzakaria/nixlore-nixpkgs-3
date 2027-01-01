From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-nightscout: modernize
Date: Fri, 01 Jan 2027 19:59:23 +0000
Message-ID: <610260.patch.c2add47a19c3@nixpkgs.nixlore.dev>
In-Reply-To: <610260@nixpkgs.nixlore.dev>
References: <610260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610260/commits/c2add47a19c35a3ce8cf09562695b0229fe286c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated py-nightscout package to use pyproject and setuptools.
---
 .../python-modules/py-nightscout/default.nix       | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/py-nightscout/default.nix b/pkgs/development/python-modules/py-nightscout/default.nix
index 311b7fd76d0d..ec6ddb0cb75c 100644
--- a/pkgs/development/python-modules/py-nightscout/default.nix
+++ b/pkgs/development/python-modules/py-nightscout/default.nix
@@ -8,21 +8,24 @@
   pytestCheckHook,
   python-dateutil,
   pytz,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "py-nightscout";
   version = "1.3.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marciogranzotto";
     repo = "py-nightscout";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-byjGTQ6fTeTNTmat8YwMUljV2NPqHJgjMMwUQkxXMQs=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     python-dateutil
     pytz
     aiohttp
@@ -39,7 +42,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library that provides an interface to Nightscout";
     homepage = "https://github.com/marciogranzotto/py-nightscout";
+    changelog = "https://github.com/marciogranzotto/py-nightscout/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
