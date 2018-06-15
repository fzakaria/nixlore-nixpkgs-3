From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] udiskie: Add libappindicator-gtk3 runtime dependency
Date: Fri, 15 Jun 2018 03:48:14 +0000
Message-ID: <42063.patch.2161856813a4@nixpkgs.nixlore.dev>
In-Reply-To: <42063@nixpkgs.nixlore.dev>
References: <42063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42063/commits/2161856813a44889628d91b843540fbf9c5260b7
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to support the --appindicator --tray command line flag.
---
 pkgs/applications/misc/udiskie/default.nix    |  9 +++++---
 .../python-modules/gbulb/default.nix          | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 30 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/gbulb/default.nix

diff --git a/pkgs/applications/misc/udiskie/default.nix b/pkgs/applications/misc/udiskie/default.nix
index 1db0e4be1966..f7d139026661 100644
--- a/pkgs/applications/misc/udiskie/default.nix
+++ b/pkgs/applications/misc/udiskie/default.nix
@@ -1,10 +1,12 @@
 { stdenv, fetchFromGitHub, asciidoc-full, gettext
-, gobjectIntrospection, gtk3, hicolor-icon-theme, libnotify, librsvg
+, gobjectIntrospection, gtk3, hicolor-icon-theme, libappindicator-gtk3, libnotify, librsvg
 , udisks2, wrapGAppsHook
 , buildPythonApplication
 , docopt
+, gbulb
 , pygobject3
 , pyyaml
+, wheel
 }:
 
 buildPythonApplication rec {
@@ -23,11 +25,12 @@ buildPythonApplication rec {
     hicolor-icon-theme
     wrapGAppsHook
     librsvg              # required for loading svg icons (udiskie uses svg icons)
+    wheel
   ];
 
   propagatedBuildInputs = [
-    gettext gobjectIntrospection gtk3 libnotify docopt
-    pygobject3 pyyaml udisks2
+    gettext gobjectIntrospection gtk3 libnotify docopt gbulb
+    pygobject3 pyyaml udisks2 libappindicator-gtk3
   ];
 
   postBuild = "make -C doc";
diff --git a/pkgs/development/python-modules/gbulb/default.nix b/pkgs/development/python-modules/gbulb/default.nix
new file mode 100644
index 000000000000..3fb1e9b0349a
--- /dev/null
+++ b/pkgs/development/python-modules/gbulb/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, pygobject3
+, gobjectIntrospection
+, gtk3
+}:
+
+buildPythonPackage rec {
+  version = "0.5.3";
+  pname = "gbulb";
+  name = "${pname}-${version}";
+
+  propagatedBuildInputs = [pygobject3 gobjectIntrospection gtk3];
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "19byqicjgb68s2lgadmwsj4c5nw7lgvz88xl90d8rvnl5vd2zs80";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = http://flask.pocoo.org/;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5aea6571d2be..50623fcdcca7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -259,6 +259,8 @@ in {
 
   diff-match-patch = callPackage ../development/python-modules/diff-match-patch { };
 
+  gbulb = callPackage ../development/python-modules/gbulb { };
+
   globus-sdk = callPackage ../development/python-modules/globus-sdk { };
 
   goocalendar = callPackage ../development/python-modules/goocalendar { };
