From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperwork: 1.2.2 -> 1.2.4
Date: Sat, 15 Sep 2018 12:37:42 +0000
Message-ID: <46695.patch.992c4302a68a@nixpkgs.nixlore.dev>
In-Reply-To: <46695@nixpkgs.nixlore.dev>
References: <46695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46695/commits/992c4302a68a9bf4c74e3c43650cb7d64d0c9ef1
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paperwork/backend.nix | 18 +++++++-----------
 pkgs/applications/office/paperwork/default.nix | 18 +++++++-----------
 pkgs/applications/office/paperwork/source.nix  | 16 ++++++++++++++++
 3 files changed, 30 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/applications/office/paperwork/source.nix

diff --git a/pkgs/applications/office/paperwork/backend.nix b/pkgs/applications/office/paperwork/backend.nix
index 9e17d807fb14..8e42bccc57ea 100644
--- a/pkgs/applications/office/paperwork/backend.nix
+++ b/pkgs/applications/office/paperwork/backend.nix
@@ -1,23 +1,19 @@
-{ buildPythonPackage, lib, fetchFromGitHub
+{ buildPythonPackage, lib
 
 , isPy3k, isPyPy
 
 , pyenchant, simplebayes, pillow, pycountry, whoosh, termcolor
 , python-Levenshtein, pyinsane2, pygobject3, pyocr, natsort
 
-, pkgs
+, pkgs, callPackage
 }:
-
-buildPythonPackage rec {
+let
+  source = (callPackage ./source.nix {});
+in buildPythonPackage rec {
   pname = "paperwork-backend";
-  version = "1.2.2";
+  inherit (source) version;
 
-  src = fetchFromGitHub {
-    owner = "openpaperwork";
-    repo = "paperwork-backend";
-    rev = version;
-    sha256 = "1rvf06vphm32601ja1bfkfkfpgjxiv0lh4yxjy31jll0bfnsf7pf";
-  };
+  src = source.backend;
 
   # Python 2.x is not supported.
   disabled = !isPy3k && !isPyPy;
diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
index 14cde8415fd7..8ac00488366b 100644
--- a/pkgs/applications/office/paperwork/default.nix
+++ b/pkgs/applications/office/paperwork/default.nix
@@ -1,20 +1,16 @@
-{ lib, python3Packages, fetchFromGitHub, gtk3, cairo
+{ lib, python3Packages, gtk3, cairo
 , aspellDicts, buildEnv
 , gnome3, hicolor-icon-theme, librsvg
 , xvfb_run, dbus, libnotify
+, callPackage
 }:
-
-python3Packages.buildPythonApplication rec {
+let
+  source = (callPackage ./source.nix {});
+in python3Packages.buildPythonApplication rec {
   name = "paperwork-${version}";
-  # Don't forget to also update paperwork-backend when updating this!
-  version = "1.2.2";
+  inherit (source) version;
 
-  src = fetchFromGitHub {
-    repo = "paperwork";
-    owner = "openpaperwork";
-    rev = version;
-    sha256 = "1nb5sna2s952xb7c89qccg9qp693pyqj8g7xz16ll16ydfqnzsdk";
-  };
+  src = source.frontend;
 
   # Patch out a few paths that assume that we're using the FHS:
   postPatch = ''
diff --git a/pkgs/applications/office/paperwork/source.nix b/pkgs/applications/office/paperwork/source.nix
new file mode 100644
index 000000000000..c9fd17d07cfb
--- /dev/null
+++ b/pkgs/applications/office/paperwork/source.nix
@@ -0,0 +1,16 @@
+{ python3Packages }:
+let
+  version = "1.2.4";
+in {
+  inherit version;
+  frontend = python3Packages.fetchPypi {
+    pname = "paperwork";
+    inherit version;
+    sha256 = "0kdbwdm3d7r7dna7gw5jj2lvalzzdyj4r6dvcadj3z3d0ybx4ich";
+  };
+  backend = python3Packages.fetchPypi {
+    pname = "paperwork-backend";
+    inherit version;
+    sha256 = "1fy0349dqc7aqdg1igkk5j5vw0ybhks7ykxfqnndgf0zkrrlzmfg";
+  };
+}
