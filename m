From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.rsskey: modernize
Date: Tue, 29 Dec 2026 10:23:53 +0000
Message-ID: <608869.patch.4b017eeff050@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/4b017eeff050bc7140cecc82378fa9a31bd694fb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/development/python-modules/rsskey/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rsskey/default.nix b/pkgs/development/python-modules/rsskey/default.nix
index dd566b7bd36f..48b4f3a1de43 100644
--- a/pkgs/development/python-modules/rsskey/default.nix
+++ b/pkgs/development/python-modules/rsskey/default.nix
@@ -10,19 +10,19 @@
   trio,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rsskey";
   version = "0.2.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-QedLuwd0ES2LWhZ72Cjh3+ZZ7HbRyNsyLN9lNFbY5dQ=";
   };
 
-  nativeBuildInputs = [ flit-core_3 ];
+  build-system = [ flit-core_3 ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     feedparser
     httpx
     loca
@@ -39,4 +39,4 @@ buildPythonPackage rec {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ McSinyx ];
   };
-}
+})
