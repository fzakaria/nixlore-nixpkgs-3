From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] urh: Move from misc radio
Date: Sat, 09 Feb 2019 15:13:33 +0000
Message-ID: <55483.patch.6d68eea441fe@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/6d68eea441fe9fbc9b80f84adf9e45ebe859f4a0
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/urh/default.nix  | 29 -------------------------
 pkgs/applications/radio/urh/default.nix | 29 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/applications/misc/urh/default.nix
 create mode 100644 pkgs/applications/radio/urh/default.nix

diff --git a/pkgs/applications/misc/urh/default.nix b/pkgs/applications/misc/urh/default.nix
deleted file mode 100644
index 8f490c971c71..000000000000
--- a/pkgs/applications/misc/urh/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, python3Packages
-, hackrf, rtl-sdr, airspy, limesuite }:
-
-python3Packages.buildPythonApplication rec {
-  name = "urh-${version}";
-  version = "2.5.5";
-
-  src = fetchFromGitHub {
-    owner = "jopohl";
-    repo = "urh";
-    rev = "v${version}";
-    sha256 = "14aw8bvqb32976qmm124i5sv99nwv1jvs1r9ylbsmlg31dvla7ql";
-  };
-
-  buildInputs = [ hackrf rtl-sdr airspy limesuite ];
-  propagatedBuildInputs = with python3Packages; [
-    pyqt5 numpy psutil cython pyzmq
-  ];
-
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    inherit (src.meta) homepage;
-    description = "Universal Radio Hacker: investigate wireless protocols like a boss";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ fpletz ];
-  };
-}
diff --git a/pkgs/applications/radio/urh/default.nix b/pkgs/applications/radio/urh/default.nix
new file mode 100644
index 000000000000..8f490c971c71
--- /dev/null
+++ b/pkgs/applications/radio/urh/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, python3Packages
+, hackrf, rtl-sdr, airspy, limesuite }:
+
+python3Packages.buildPythonApplication rec {
+  name = "urh-${version}";
+  version = "2.5.5";
+
+  src = fetchFromGitHub {
+    owner = "jopohl";
+    repo = "urh";
+    rev = "v${version}";
+    sha256 = "14aw8bvqb32976qmm124i5sv99nwv1jvs1r9ylbsmlg31dvla7ql";
+  };
+
+  buildInputs = [ hackrf rtl-sdr airspy limesuite ];
+  propagatedBuildInputs = with python3Packages; [
+    pyqt5 numpy psutil cython pyzmq
+  ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "Universal Radio Hacker: investigate wireless protocols like a boss";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ fpletz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 862bd236a20e..d9d6a77ab7c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19777,7 +19777,7 @@ in
 
   unpaper = callPackage ../tools/graphics/unpaper { };
 
-  urh = callPackage ../applications/misc/urh { };
+  urh = callPackage ../applications/radio/urh { };
 
   uuagc = haskell.lib.justStaticExecutables haskellPackages.uuagc;
 
