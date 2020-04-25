From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] khal: clean up deps and use with python3.pkgs; only when needed
Date: Sat, 25 Apr 2020 10:39:17 +0000
Message-ID: <85993.patch.1ae5c08abe24@nixpkgs.nixlore.dev>
In-Reply-To: <85993@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993/commits/1ae5c08abe24f62f4c078a46545161dbeb3fc16d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khal/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index 64854232ad85..0422d7566620 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -5,11 +5,11 @@
 , glibcLocales
 }:
 
-with python3.pkgs; buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "khal";
   version = "0.10.1";
 
-  src = fetchPypi {
+  src = python3.pkgs.fetchPypi {
     inherit pname version;
     sha256 = "1r8bkgjwkh7i8ygvsv51h1cnax50sb183vafg66x5snxf3dgjl6l";
   };
@@ -25,7 +25,7 @@ with python3.pkgs; buildPythonApplication rec {
     ./skip-broken-test.patch
   ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3.pkgs; [
     atomicwrites
     click
     click-log
@@ -33,7 +33,7 @@ with python3.pkgs; buildPythonApplication rec {
     dateutil
     icalendar
     lxml
-    pkgs.vdirsyncer
+    vdirsyncer
     pytz
     pyxdg
     requests_toolbelt
@@ -42,13 +42,11 @@ with python3.pkgs; buildPythonApplication rec {
     pkginfo
     freezegun
   ];
-  nativeBuildInputs = [
+  nativeBuildInputs = with python3.pkgs; [
     setuptools_scm
-    sphinx
-    sphinxcontrib_newsfeed
   ];
   checkInputs = [
-    pytest
+    python3.pkgs.pytest
     glibcLocales
   ];
   LC_ALL = "en_US.UTF-8";
