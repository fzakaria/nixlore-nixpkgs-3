From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimwiki-markdown: migrate to pyproject, modernize
Date: Fri, 01 Jan 2027 22:48:01 +0000
Message-ID: <610340.patch.293e6efd61cb@nixpkgs.nixlore.dev>
In-Reply-To: <610340@nixpkgs.nixlore.dev>
References: <610340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610340/commits/293e6efd61cb6fc1361bb08b6e24cddb40c4d656
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimwiki-markdown/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/vimwiki-markdown/package.nix b/pkgs/by-name/vi/vimwiki-markdown/package.nix
index f0214cacddbb..e095a7ddad87 100644
--- a/pkgs/by-name/vi/vimwiki-markdown/package.nix
+++ b/pkgs/by-name/vi/vimwiki-markdown/package.nix
@@ -4,21 +4,27 @@
   fetchPypi,
 }:
 
-python3Packages.buildPythonApplication rec {
-  version = "0.4.1";
-  format = "setuptools";
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "vimwiki-markdown";
+  version = "0.4.1";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit version pname;
+    inherit (finalAttrs) version pname;
     hash = "sha256-hJl0OTE6kHucVGOxgOZBG0noYRfxma3yZSrUWEssLN4=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
     markdown
     pygments
   ];
 
+  pythonImportsCheck = [ "vimwiki_markdown" ];
+
+  doCheck = false; # no tests
+
   meta = {
     description = "Vimwiki markdown plugin";
     homepage = "https://github.com/WnP/vimwiki_markdown";
@@ -26,4 +32,4 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ seqizz ];
     mainProgram = "vimwiki_markdown";
   };
-}
+})
