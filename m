From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] udiskie: Add libappindicator-gtk3 to runtime dependencies
Date: Fri, 15 Jun 2018 03:48:15 +0000
Message-ID: <42063.patch.57f8b4de6b89@nixpkgs.nixlore.dev>
In-Reply-To: <42063@nixpkgs.nixlore.dev>
References: <42063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42063/commits/57f8b4de6b89cf6215042178b4145e04506d40b6
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to support the --appindicator --tray flag.
---
 pkgs/applications/misc/udiskie/default.nix    |  5 +----
 .../python-modules/gbulb/default.nix          | 22 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gbulb/default.nix

diff --git a/pkgs/applications/misc/udiskie/default.nix b/pkgs/applications/misc/udiskie/default.nix
index f7d139026661..5b75fbbc08e1 100644
--- a/pkgs/applications/misc/udiskie/default.nix
+++ b/pkgs/applications/misc/udiskie/default.nix
@@ -3,10 +3,8 @@
 , udisks2, wrapGAppsHook
 , buildPythonApplication
 , docopt
-, gbulb
 , pygobject3
 , pyyaml
-, wheel
 }:
 
 buildPythonApplication rec {
@@ -25,11 +23,10 @@ buildPythonApplication rec {
     hicolor-icon-theme
     wrapGAppsHook
     librsvg              # required for loading svg icons (udiskie uses svg icons)
-    wheel
   ];
 
   propagatedBuildInputs = [
-    gettext gobjectIntrospection gtk3 libnotify docopt gbulb
+    gettext gobjectIntrospection gtk3 libnotify docopt
     pygobject3 pyyaml udisks2 libappindicator-gtk3
   ];
 
diff --git a/pkgs/development/python-modules/gbulb/default.nix b/pkgs/development/python-modules/gbulb/default.nix
deleted file mode 100644
index 3fb1e9b0349a..000000000000
--- a/pkgs/development/python-modules/gbulb/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi
-, pygobject3
-, gobjectIntrospection
-, gtk3
-}:
-
-buildPythonPackage rec {
-  version = "0.5.3";
-  pname = "gbulb";
-  name = "${pname}-${version}";
-
-  propagatedBuildInputs = [pygobject3 gobjectIntrospection gtk3];
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "19byqicjgb68s2lgadmwsj4c5nw7lgvz88xl90d8rvnl5vd2zs80";
-  };
-
-  meta = with stdenv.lib; {
-    homepage = http://flask.pocoo.org/;
-    license = licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 50623fcdcca7..5aea6571d2be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -259,8 +259,6 @@ in {
 
   diff-match-patch = callPackage ../development/python-modules/diff-match-patch { };
 
-  gbulb = callPackage ../development/python-modules/gbulb { };
-
   globus-sdk = callPackage ../development/python-modules/globus-sdk { };
 
   goocalendar = callPackage ../development/python-modules/goocalendar { };
