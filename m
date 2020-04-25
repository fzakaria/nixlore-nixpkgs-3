From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] khal: format inputs and arguments
Date: Sat, 25 Apr 2020 10:39:16 +0000
Message-ID: <85993.patch.e4aefe2ec581@nixpkgs.nixlore.dev>
In-Reply-To: <85993@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993/commits/e4aefe2ec581cb9798185dc82f8d5e5677e8cb85
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khal/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index 323fc501c842..64854232ad85 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -1,4 +1,9 @@
-{ stdenv, pkgs, python3, fetchpatch, glibcLocales }:
+{ stdenv
+, pkgs
+, python3
+, fetchpatch
+, glibcLocales
+}:
 
 with python3.pkgs; buildPythonApplication rec {
   pname = "khal";
@@ -37,8 +42,15 @@ with python3.pkgs; buildPythonApplication rec {
     pkginfo
     freezegun
   ];
-  nativeBuildInputs = [ setuptools_scm sphinx sphinxcontrib_newsfeed ];
-  checkInputs = [ pytest glibcLocales ];
+  nativeBuildInputs = [
+    setuptools_scm
+    sphinx
+    sphinxcontrib_newsfeed
+  ];
+  checkInputs = [
+    pytest
+    glibcLocales
+  ];
   LC_ALL = "en_US.UTF-8";
 
   postPatch = ''
