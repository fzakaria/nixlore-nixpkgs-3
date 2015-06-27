From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qutebrowser: update to git master
Date: Sat, 27 Jun 2015 23:27:42 +0000
Message-ID: <8536.patch.e2398a2361d1@nixpkgs.nixlore.dev>
In-Reply-To: <8536@nixpkgs.nixlore.dev>
References: <8536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8536/commits/e2398a2361d1f3c2f6e46ff6cb3b5f92f39a21a2
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qutebrowser is actively developed, sticking to stable
versions doesn’t make any sense.
Also fixed formatting.
---
 .../browsers/qutebrowser/default.nix          | 36 ++++++++++---------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index d97f36f1151f..f0c411f45706 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -1,25 +1,27 @@
-{ stdenv, fetchurl, python, buildPythonPackage, qt5, pyqt5, jinja2, pygments, pyyaml, pypeg2}:
+{ stdenv, fetchgit, python, buildPythonPackage, qt5, pyqt5, jinja2, pygments, pyyaml, pypeg2 }:
 
-let version = "0.2.1"; in
+let version = "0.3-pre"; in
 
 buildPythonPackage {
   name = "qutebrowser-${version}";
   namePrefix = "";
-  
-  src = fetchurl {
-    url = "https://github.com/The-Compiler/qutebrowser/releases/download/v${version}/qutebrowser-${version}.tar.gz";
-    sha256 = "b741a1a0336b8d36133603a3318d1c4c63c9abf50212919200cd2ae665b07111";
-    };
-    # Needs tox
-    doCheck = false;
 
-    propagatedBuildInputs = [
-      python pyyaml pyqt5 jinja2 pygments pypeg2
-    ];
-    
-    meta = {
-      homepage = https://github.com/The-Compiler/qutebrowser;
-      description = "Keyboard-focused browser with a minimal GUI";
-      license = stdenv.lib.licenses.gpl3Plus;
+  src = fetchgit {
+    url = "https://github.com/The-Compiler/qutebrowser.git";
+    rev = "f31f254d9bf3ffd4ef95089f4924e5c45d8c0f78";
+    sha256 = "0virh71q9qyh7ggk5p6h3gjv30gr2jn8am6yq8xzbslchck0rkcr";
+  };
+
+  # Needs tox
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    python pyyaml pyqt5 jinja2 pygments pypeg2
+  ];
+
+  meta = {
+    homepage = https://github.com/The-Compiler/qutebrowser;
+    description = "Keyboard-focused browser with a minimal GUI";
+    license = stdenv.lib.licenses.gpl3Plus;
   };
 }
