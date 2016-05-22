From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] paper-gtk-theme: moved from "pkgs/misc/themes/gtk3/" to "pkgs/misc/themes/"
Date: Sun, 22 May 2016 13:50:05 +0000
Message-ID: <15619.patch.9752218d40a0@nixpkgs.nixlore.dev>
In-Reply-To: <15619@nixpkgs.nixlore.dev>
References: <15619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15619/commits/9752218d40a00ae558c6710a1043fa713f106f7c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/gtk3/paper-gtk-theme/default.nix   | 29 -------------------
 pkgs/misc/themes/paper-gtk-theme/default.nix  | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix
 create mode 100644 pkgs/misc/themes/paper-gtk-theme/default.nix

diff --git a/pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix b/pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix
deleted file mode 100644
index c7cf3a871b58..000000000000
--- a/pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, gtk }:
-
-stdenv.mkDerivation rec {
-  version = "6a5f14cfe697b0a829456a1fd560acdcddc6043f";
-  name = "paper-gtk-theme-${version}";
-
-  src = fetchFromGitHub {
-    owner = "snwh";
-    repo = "paper-gtk-theme";
-    sha256 = "0kyn3a6sq0z22vds6szl630jv20pjskjbdg0wc8abxzwg0vwxc5m";
-    rev = version;
-  };
-
-  dontBuild = true;
-  installPhase = ''
-    mkdir -p $out/share/themes/Paper/
-    cp -r ./Paper/ $out/share/themes/
-  '';
-
-  preferLocalBuild = true;
-
-  meta = with stdenv.lib; {
-    description = "A modern desktop theme suite featuring a mostly flat with a minimal use of shadows for depth";
-    homepage = "http://snwh.org/paper/";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.simonvandel ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/misc/themes/paper-gtk-theme/default.nix b/pkgs/misc/themes/paper-gtk-theme/default.nix
new file mode 100644
index 000000000000..c7cf3a871b58
--- /dev/null
+++ b/pkgs/misc/themes/paper-gtk-theme/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, gtk }:
+
+stdenv.mkDerivation rec {
+  version = "6a5f14cfe697b0a829456a1fd560acdcddc6043f";
+  name = "paper-gtk-theme-${version}";
+
+  src = fetchFromGitHub {
+    owner = "snwh";
+    repo = "paper-gtk-theme";
+    sha256 = "0kyn3a6sq0z22vds6szl630jv20pjskjbdg0wc8abxzwg0vwxc5m";
+    rev = version;
+  };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share/themes/Paper/
+    cp -r ./Paper/ $out/share/themes/
+  '';
+
+  preferLocalBuild = true;
+
+  meta = with stdenv.lib; {
+    description = "A modern desktop theme suite featuring a mostly flat with a minimal use of shadows for depth";
+    homepage = "http://snwh.org/paper/";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.simonvandel ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fda55102d7f..2da9f2324223 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2799,7 +2799,7 @@ in
 
   pamtester = callPackage ../tools/security/pamtester { };
 
-  paper-gtk-theme = callPackage ../misc/themes/gtk3/paper-gtk-theme { };
+  paper-gtk-theme = callPackage ../misc/themes/paper-gtk-theme { };
 
   par2cmdline = callPackage ../tools/networking/par2cmdline { };
 
