From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] liberationsansnarrow: rename to liberation-sans-narrow
Date: Sat, 01 Dec 2018 19:25:39 +0000
Message-ID: <51331.patch.85506ebf3314@nixpkgs.nixlore.dev>
In-Reply-To: <51331@nixpkgs.nixlore.dev>
References: <51331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51331/commits/85506ebf3314040c611573376add5f6eaa86cbcd
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fonts/liberation-sans-narrow/default.nix  | 39 +++++++++++++++++++
 .../fonts/liberationsansnarrow/default.nix    | 39 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 41 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/data/fonts/liberation-sans-narrow/default.nix
 delete mode 100644 pkgs/data/fonts/liberationsansnarrow/default.nix

diff --git a/pkgs/data/fonts/liberation-sans-narrow/default.nix b/pkgs/data/fonts/liberation-sans-narrow/default.nix
new file mode 100644
index 000000000000..97a1ff70f491
--- /dev/null
+++ b/pkgs/data/fonts/liberation-sans-narrow/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, fontforge, pythonPackages, python }:
+
+stdenv.mkDerivation rec {
+  pname = "liberation-sans-narrow";
+  version = "1.07.6";
+
+  src = fetchFromGitHub {
+    owner = "liberationfonts";
+    repo = pname;
+    rev = version;
+    sha256 = "1qw554jbdnqkg6pjjl4cqkgsalq3398kzvww2naw30vykcz752bm";
+  };
+
+  buildInputs = [ fontforge pythonPackages.fonttools python ];
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp -v $(find . -name '*Narrow*.ttf') $out/share/fonts/truetype
+
+    mkdir -p "$out/doc/${pname}-${version}"
+    cp -v AUTHORS ChangeLog COPYING License.txt README "$out/doc/${pname}-${version}" || true
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Liberation Sans Narrow Font Family is a replacement for Arial Narrow";
+    longDescription = ''
+      Liberation Sans Narrow is a font originally created by Ascender
+      Inc and licensed to Oracle Corporation under a GPLv2 license. It is
+      metrically compatible with the commonly used Arial Narrow fonts
+      on Microsoft systems. It is no longer distributed with the
+      latest versions of the Liberation Fonts, as Red Hat has changed the
+      license to the Open Font License.
+    '';
+
+    license = licenses.gpl2;
+    homepage = https://github.com/liberationfonts;
+    maintainers = [ maintainers.leenaars ];
+  };
+}
diff --git a/pkgs/data/fonts/liberationsansnarrow/default.nix b/pkgs/data/fonts/liberationsansnarrow/default.nix
deleted file mode 100644
index eb9afcdf9f96..000000000000
--- a/pkgs/data/fonts/liberationsansnarrow/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchFromGitHub, fontforge, pythonPackages, python }:
-
-stdenv.mkDerivation rec {
-  name = "liberationsansnarrow-${version}";
-  version = "1.07.6";
-
-  src = fetchFromGitHub {
-    owner = "liberationfonts";
-    repo = "liberation-sans-narrow";
-    rev = version;
-    sha256 = "1qw554jbdnqkg6pjjl4cqkgsalq3398kzvww2naw30vykcz752bm";
-  };
-
-  buildInputs = [ fontforge pythonPackages.fonttools python ];
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp -v $(find . -name '*Narrow*.ttf') $out/share/fonts/truetype
-
-    mkdir -p "$out/doc/${name}"
-    cp -v AUTHORS ChangeLog COPYING License.txt README "$out/doc/${name}" || true
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Liberation Sans Narrow Font Family is a replacement for Arial Narrow";
-    longDescription = ''
-      Liberation Sans Narrow is a font originally created by Ascender
-      Inc and licensed to Oracle Corporation under a GPLv2 license. It is
-      metrically compatible with the commonly used Arial Narrow fonts
-      on Microsoft systems. It is no longer distributed with the
-      latest versions of the Liberation Fonts, as Red Hat has changed the
-      license to the Open Font License.
-    '';
-
-    license = licenses.gpl2;
-    homepage = https://github.com/liberationfonts;
-    maintainers = [ maintainers.leenaars ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2e130a59bbdd..9e829b182484 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -161,6 +161,7 @@ mapAliases ({
   libdbusmenu_qt5 = libsForQt5.libdbusmenu;  # added 2015-12-19
   liberation_ttf_v1_from_source = liberation_ttf_v1; # added 2018-12-12
   liberation_ttf_v2_from_source = liberation_ttf_v2; # added 2018-12-12
+  liberationsansnarrow = liberation-sans-narrow; # added 2018-12-12
   libgnome_keyring = libgnome-keyring; # added 2018-02-25
   libgnome_keyring3 = libgnome-keyring3; # added 2018-02-25
   libgumbo = gumbo; # added 2018-01-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 778ffe25ffcf..7d02d360cb65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15387,7 +15387,7 @@ with pkgs;
     ;
   liberation_ttf = liberation_ttf_v2;
 
-  liberationsansnarrow = callPackage ../data/fonts/liberationsansnarrow { };
+  liberation-sans-narrow = callPackage ../data/fonts/liberation-sans-narrow { };
 
   liberastika = callPackage ../data/fonts/liberastika { };
 
