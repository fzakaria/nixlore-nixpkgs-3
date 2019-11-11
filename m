From: "tekeri" <47343275+tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] circus: move out of python packages set
Date: Mon, 11 Nov 2019 07:56:34 +0000
Message-ID: <73199.patch.ebf7f0c13db2@nixpkgs.nixlore.dev>
In-Reply-To: <73199@nixpkgs.nixlore.dev>
References: <73199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73199/commits/ebf7f0c13db2e0e38af46353aec2e95d6775a725
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/circus/default.nix         | 30 -------------------
 pkgs/tools/networking/circus/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 32 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/circus/default.nix
 create mode 100644 pkgs/tools/networking/circus/default.nix

diff --git a/pkgs/development/python-modules/circus/default.nix b/pkgs/development/python-modules/circus/default.nix
deleted file mode 100644
index 3f3696486f54..000000000000
--- a/pkgs/development/python-modules/circus/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi
-, iowait, psutil, pyzmq, tornado_4, mock }:
-
-buildPythonPackage rec {
-  pname = "circus";
-  version = "0.15.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "d1603cf4c4f620ce6593d3d2a67fad25bf0242183ea24110d8bb1c8079c55d1b";
-  };
-
-  postPatch = ''
-    # relax version restrictions to fix build
-    substituteInPlace setup.py \
-      --replace "pyzmq>=13.1.0,<17.0" "pyzmq>13.1.0"
-  '';
-
-  checkInputs = [ mock ];
-
-  doCheck = false; # weird error
-
-  propagatedBuildInputs = [ iowait psutil pyzmq tornado_4 ];
-
-  meta = with stdenv.lib; {
-    description = "A process and socket manager";
-    homepage = "https://github.circus.com/circus-tent/circus";
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/tools/networking/circus/default.nix b/pkgs/tools/networking/circus/default.nix
new file mode 100644
index 000000000000..72b15f8dada3
--- /dev/null
+++ b/pkgs/tools/networking/circus/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, buildPythonApplication, fetchPypi
+, iowait, psutil, pyzmq, tornado_4, mock }:
+
+buildPythonApplication rec {
+  pname = "circus";
+  version = "0.15.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d1603cf4c4f620ce6593d3d2a67fad25bf0242183ea24110d8bb1c8079c55d1b";
+  };
+
+  postPatch = ''
+    # relax version restrictions to fix build
+    substituteInPlace setup.py \
+      --replace "pyzmq>=13.1.0,<17.0" "pyzmq>13.1.0"
+  '';
+
+  checkInputs = [ mock ];
+
+  doCheck = false; # weird error
+
+  propagatedBuildInputs = [ iowait psutil pyzmq tornado_4 ];
+
+  meta = with stdenv.lib; {
+    description = "A process and socket manager";
+    homepage = "https://github.circus.com/circus-tent/circus";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fe2129fef67..11b24ca781a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2309,6 +2309,8 @@ in
     buildGoModule = buildGo112Module;
   };
 
+  circus = python3Packages.callPackage ../tools/networking/circus { };
+
   # Cleanup before 20.03:
   citrix_receiver = throw "citrix_receiver has been discontinued by Citrix (https://docs.citrix.com/en-us/citrix-workspace-app.html). Please use citrix_workspace.";
   citrix_receiver_13_10_0 = citrix_receiver;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9df5646d8eb..b507137649da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1643,8 +1643,6 @@ in {
 
   cmarkgfm = callPackage ../development/python-modules/cmarkgfm { };
 
-  circus = callPackage ../development/python-modules/circus {};
-
   colorcet = callPackage ../development/python-modules/colorcet { };
 
   coloredlogs = callPackage ../development/python-modules/coloredlogs { };
