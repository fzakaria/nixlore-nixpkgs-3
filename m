From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plano-theme: 3.28-3 -> 3.30-1
Date: Wed, 19 Dec 2018 12:33:05 +0000
Message-ID: <52520.patch.91e1e2fd9267@nixpkgs.nixlore.dev>
In-Reply-To: <52520@nixpkgs.nixlore.dev>
References: <52520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52520/commits/91e1e2fd9267feaae70bf3f26289b58cbb9713fc
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/plano/default.nix | 33 ++++++++++++++++++++++++++++++
 pkgs/misc/themes/plano/default.nix | 33 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 +-
 3 files changed, 34 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/data/themes/plano/default.nix
 delete mode 100644 pkgs/misc/themes/plano/default.nix

diff --git a/pkgs/data/themes/plano/default.nix b/pkgs/data/themes/plano/default.nix
new file mode 100644
index 000000000000..f876fbb933b4
--- /dev/null
+++ b/pkgs/data/themes/plano/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, gdk_pixbuf, gtk_engines, gtk-engine-murrine }:
+
+stdenv.mkDerivation rec {
+  name = "plano-theme-${version}";
+  version = "3.30-1";
+
+  src = fetchFromGitHub {
+    owner = "lassekongo83";
+    repo = "plano-theme";
+    rev = "v${version}";
+    sha256 = "152iqfhwxmxx817n05j603263nbmry626zxq8hiljww8zpmqh8j2";
+  };
+
+  buildInputs = [ gdk_pixbuf gtk_engines ];
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -dm 755 $out/share/themes/Plano
+    cp -a * $out/share/themes/Plano/
+    rm $out/share/themes/Plano/LICENSE
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Flat theme for GNOME & Xfce4";
+    homepage = https://github.com/lassekongo83/plano-theme;
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.romildo ];
+  };
+}
diff --git a/pkgs/misc/themes/plano/default.nix b/pkgs/misc/themes/plano/default.nix
deleted file mode 100644
index e1d319ba8c14..000000000000
--- a/pkgs/misc/themes/plano/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, fetchFromGitHub, gdk_pixbuf, gtk_engines, gtk-engine-murrine }:
-
-stdenv.mkDerivation rec {
-  name = "plano-theme-${version}";
-  version = "3.28-3";
-
-  src = fetchFromGitHub {
-    owner = "lassekongo83";
-    repo = "plano-theme";
-    rev = "v${version}";
-    sha256 = "0k9jgnifc2s8vsw9fanknx1mg8vlh6qa1cbb910nm4vgrxsbrc74";
-  };
-
-  buildInputs = [ gdk_pixbuf gtk_engines ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    install -dm 755 $out/share/themes/Plano
-    cp -a * $out/share/themes/Plano/
-    rm $out/share/themes/Plano/LICENSE
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Flat theme for GNOME & Xfce4";
-    homepage = https://github.com/lassekongo83/plano-theme;
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 933f83c90d2b..d7392bc8c9c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22653,7 +22653,7 @@ in
 
   pjsip = callPackage ../applications/networking/pjsip { };
 
-  plano-theme = callPackage ../misc/themes/plano { };
+  plano-theme = callPackage ../data/themes/plano { };
 
   ppsspp = libsForQt5.callPackage ../misc/emulators/ppsspp { };
 
