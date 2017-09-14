From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clearlooks-phenix: 5.0.7 -> 7.0.1
Date: Thu, 14 Sep 2017 16:04:38 +0000
Message-ID: <29378.patch.4fc45f33ef70@nixpkgs.nixlore.dev>
In-Reply-To: <29378@nixpkgs.nixlore.dev>
References: <29378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29378/commits/4fc45f33ef70a205cbf1475e925fb97f139c0eb0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/themes/clearlooks-phenix/default.nix | 36 +++++++++++++++++++
 .../themes/gtk3/clearlooks-phenix/default.nix | 36 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/misc/themes/clearlooks-phenix/default.nix
 delete mode 100644 pkgs/misc/themes/gtk3/clearlooks-phenix/default.nix

diff --git a/pkgs/misc/themes/clearlooks-phenix/default.nix b/pkgs/misc/themes/clearlooks-phenix/default.nix
new file mode 100644
index 000000000000..51320e18c1a3
--- /dev/null
+++ b/pkgs/misc/themes/clearlooks-phenix/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "7.0.1";
+  name = "clearlooks-phenix-${version}";
+
+  src = fetchurl {
+    url = "http://github.com/jpfleury/clearlooks-phenix/archive/${version}.tar.gz";
+    sha256 = "1x2psfbhxc3bk3q795bafxv6p890yfsankfw64p44q4r1x0236ra";
+  };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share/themes/Clearlooks-Phenix
+    cp -r . $out/share/themes/Clearlooks-Phenix/
+  '';
+
+  preferLocalBuild = true;
+
+  meta = with stdenv.lib; {
+    description = "GTK3 port of the Clearlooks theme";
+    longDescription = ''
+      The Clearlooks-Phénix project aims at creating a GTK3 port of Clearlooks,
+      the default theme for Gnome 2. Style is also included for GTK2, Unity and
+      for Metacity, Openbox and Xfwm4 window managers.
+
+      You should install this theme into your user profile and then set
+      GTK_DATA_PREFIX to `~/.nix-profile`.
+    '';
+    homepage = https://github.com/jpfleury/clearlooks-phenix;
+    downloadPage = https://github.com/jpfleury/clearlooks-phenix/releases;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.prikhi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/themes/gtk3/clearlooks-phenix/default.nix b/pkgs/misc/themes/gtk3/clearlooks-phenix/default.nix
deleted file mode 100644
index bea08bcdf141..000000000000
--- a/pkgs/misc/themes/gtk3/clearlooks-phenix/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  version = "5.0.7";
-  name = "clearlooks-phenix-${version}";
-
-  src = fetchurl {
-    url = "http://github.com/jpfleury/clearlooks-phenix/archive/${version}.tar.gz";
-    sha256 = "107jx3p3zwzy8xy0m8hwzs1kp8j60xgc3dja27r3vwhb3x3y1i8k";
-  };
-
-  dontBuild = true;
-  installPhase = ''
-    mkdir -p $out/share/themes/Clearlooks-Phenix
-    cp -r . $out/share/themes/Clearlooks-Phenix/
-  '';
-
-  preferLocalBuild = true;
-
-  meta = with stdenv.lib; {
-    description = "GTK3 port of the Clearlooks theme";
-    longDescription = ''
-      The Clearlooks-Phénix project aims at creating a GTK3 port of Clearlooks,
-      the default theme for Gnome 2. Style is also included for GTK2, Unity and
-      for Metacity, Openbox and Xfwm4 window managers.
-
-      You should install this theme into your user profile and then set
-      GTK_DATA_PREFIX to `~/.nix-profile`.
-    '';
-    homepage = https://github.com/jpfleury/clearlooks-phenix;
-    downloadPage = https://github.com/jpfleury/clearlooks-phenix/releases;
-    license = licenses.gpl3;
-    maintainers = [ maintainers.prikhi ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67b8537cf902..69b300cb511c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17855,7 +17855,7 @@ with pkgs;
 
   ### DESKTOP ENVIRONMENTS
 
-  clearlooks-phenix = callPackage ../misc/themes/gtk3/clearlooks-phenix { };
+  clearlooks-phenix = callPackage ../misc/themes/clearlooks-phenix { };
 
   enlightenment = recurseIntoAttrs (callPackage ../desktops/enlightenment {
     callPackage = newScope pkgs.enlightenment;
