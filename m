From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/35] flrig: Move from misc to radio
Date: Sat, 09 Feb 2019 15:13:09 +0000
Message-ID: <55483.patch.5dba54d286ee@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/5dba54d286ee954a246b7e41a956fa7e64505830
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flrig/default.nix  | 33 -----------------------
 pkgs/applications/radio/flrig/default.nix | 33 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +-
 3 files changed, 34 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/misc/flrig/default.nix
 create mode 100644 pkgs/applications/radio/flrig/default.nix

diff --git a/pkgs/applications/misc/flrig/default.nix b/pkgs/applications/misc/flrig/default.nix
deleted file mode 100644
index de4b448b5c37..000000000000
--- a/pkgs/applications/misc/flrig/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv
-, fetchurl
-, fltk13
-, libjpeg
-, pkgconfig
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.3.42";
-  pname = "flrig";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/fldigi/${pname}-${version}.tar.gz";
-    sha256 = "10qn710ms145zq2xzb6z2fnygxmh5pmfmyfdbphrc7mrvd0phzp0";
-  };
-
-  buildInputs = [
-    fltk13
-    libjpeg
-  ];
-
-  nativeBuildInputs = [
-    pkgconfig
-  ];
-
-  meta = {
-    description = "Digital modem rig control program";
-    homepage = https://sourceforge.net/projects/fldigi/;
-    license = stdenv.lib.licenses.gpl3Plus;
-    maintainers = with stdenv.lib.maintainers; [ dysinger ];
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/radio/flrig/default.nix b/pkgs/applications/radio/flrig/default.nix
new file mode 100644
index 000000000000..de4b448b5c37
--- /dev/null
+++ b/pkgs/applications/radio/flrig/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, fetchurl
+, fltk13
+, libjpeg
+, pkgconfig
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.3.42";
+  pname = "flrig";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/fldigi/${pname}-${version}.tar.gz";
+    sha256 = "10qn710ms145zq2xzb6z2fnygxmh5pmfmyfdbphrc7mrvd0phzp0";
+  };
+
+  buildInputs = [
+    fltk13
+    libjpeg
+  ];
+
+  nativeBuildInputs = [
+    pkgconfig
+  ];
+
+  meta = {
+    description = "Digital modem rig control program";
+    homepage = https://sourceforge.net/projects/fldigi/;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = with stdenv.lib.maintainers; [ dysinger ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 745bb2c1c8ed..64a2f8d8a7ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17024,7 +17024,7 @@ in
 
   flmsg = callPackage ../applications/misc/flmsg { };
 
-  flrig = callPackage ../applications/misc/flrig { };
+  flrig = callPackage ../applications/radio/flrig { };
 
   flwrap = callPackage ../applications/misc/flwrap { };
 
