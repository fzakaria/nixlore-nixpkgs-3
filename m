From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pysolfc: 2.6.4 -> 2.8.0
Date: Mon, 09 Mar 2020 21:23:53 +0000
Message-ID: <82183.patch.f7618a27fccf@nixpkgs.nixlore.dev>
In-Reply-To: <82183@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183/commits/f7618a27fccfcf692ee173c25b6c2b3df43c35b5
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pysolfc/default.nix           | 29 +++++++++---------------
 pkgs/games/pysolfc/pysolfc-datadir.patch | 19 ----------------
 2 files changed, 11 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/games/pysolfc/pysolfc-datadir.patch

diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
index 48c06c0eab63..6d9b9d5a5e79 100644
--- a/pkgs/games/pysolfc/default.nix
+++ b/pkgs/games/pysolfc/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchzip, buildPythonApplication, python3Packages
-  , desktop-file-utils, freecell-solver }:
+, freecell-solver }:
 
 buildPythonApplication rec {
   pname = "PySolFC";
-  version = "2.6.4";
+  version = "2.8.0";
 
   src = fetchzip {
     url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySolFC/PySolFC-${version}/PySolFC-${version}.tar.xz";
-    sha256 = "1bd84law5b1yga3pryggdvlfvm0l62gci2q8y3q79cysdk3z4w3z";
+    sha256 = "01j7lyp7hbybmvph2ww67a6jp455a5ln7pzbs9d1762r323yz5sy";
   };
 
   cardsets = fetchzip {
@@ -15,30 +15,23 @@ buildPythonApplication rec {
     sha256 = "0h0fibjv47j8lkc1bwnlbbvrx2nr3l2hzv717kcgagwhc7v2mrqh";
   };
 
+  postPatch = ''
+    sed -i s:/usr/share/PySolFC:$out/share/PySolFC: pysollib/settings.py
+  '';
+
+  dontUseSetuptoolsCheck = true;
+
   propagatedBuildInputs = with python3Packages; [
-    tkinter six random2
-    # optional :
+    attrs configobj six random2 pysol_cards pycotap tkinter
+    #  optional :
     pygame freecell-solver pillow
   ];
 
-  patches = [
-    ./pysolfc-datadir.patch
-  ];
-
-  nativeBuildInputs = [ desktop-file-utils ];
-  postPatch = ''
-    desktop-file-edit --set-key Icon --set-value ${placeholder "out"}/share/icons/pysol01.png data/pysol.desktop
-    desktop-file-edit --set-key Comment --set-value "${meta.description}" data/pysol.desktop
-  '';
-
   postInstall = ''
     mkdir $out/share/PySolFC/cardsets
     cp -r $cardsets/* $out/share/PySolFC/cardsets
   '';
 
-  # No tests in archive
-  doCheck = false;
-
   meta = with stdenv.lib; {
     description = "A collection of more than 1000 solitaire card games";
     homepage = https://pysolfc.sourceforge.io;
diff --git a/pkgs/games/pysolfc/pysolfc-datadir.patch b/pkgs/games/pysolfc/pysolfc-datadir.patch
deleted file mode 100644
index d9f1cf4e09f5..000000000000
--- a/pkgs/games/pysolfc/pysolfc-datadir.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/pysollib/util.py b/pysollib/util.py
-index 8de3f00..26f4bc7 100644
---- a/pysollib/util.py
-+++ b/pysollib/util.py
-@@ -110,13 +110,7 @@ class DataLoader:
-         head, tail = os.path.split(argv0)
-         if not head:
-             head = os.curdir
--        # dir where placed startup script
--        path.append(head)
--        path.append(os.path.join(head, "data"))
--        path.append(os.path.join(head, os.pardir, "data"))
--        # dir where placed pysol package
--        path.append(os.path.join(sys.path[0], "data"))
--        path.append(os.path.join(sys.path[0], "pysollib", "data"))
-+        path.append(os.path.join(head, "..", "share", "PySolFC"))
-         # from settings.py
-         path.extend(DATA_DIRS)
-         # check path for valid directories
