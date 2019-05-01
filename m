From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] tetra-gtk-theme: 201905 -> 201905r1
Date: Wed, 01 May 2019 15:44:07 +0000
Message-ID: <60649.patch.f78a3b5dc39f@nixpkgs.nixlore.dev>
In-Reply-To: <60649@nixpkgs.nixlore.dev>
References: <60649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60649/commits/f78a3b5dc39f69b8dccf9040dd2e836e675b88b9
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rename to adementary-theme, following upstream
- Update to version 201905r1
---
 pkgs/data/themes/adementary/default.nix | 36 +++++++++++++++++++++++++
 pkgs/data/themes/tetra/default.nix      | 36 -------------------------
 pkgs/top-level/all-packages.nix         |  4 +--
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/data/themes/adementary/default.nix
 delete mode 100644 pkgs/data/themes/tetra/default.nix

diff --git a/pkgs/data/themes/adementary/default.nix b/pkgs/data/themes/adementary/default.nix
new file mode 100644
index 000000000000..40190d65d5ed
--- /dev/null
+++ b/pkgs/data/themes/adementary/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, gtk3, sassc }:
+
+stdenv.mkDerivation rec {
+  pname = "adementary-theme";
+  version = "201905r1";
+
+  src = fetchFromGitHub {
+    owner  = "hrdwrrsk";
+    repo   = pname;
+    rev    = version;
+    sha256 = "14y5s18g9r2c1ciw1skfksn09gvqgy8vjvwbr0z8gacf0jc2apqk";
+  };
+
+  preBuild = ''
+    # Shut up inkscape's warnings
+    export HOME="$NIX_BUILD_ROOT"
+  '';
+
+  nativeBuildInputs = [ sassc ];
+  buildInputs = [ gtk3 ];
+
+  postPatch = "patchShebangs .";
+
+  installPhase = ''
+    mkdir -p $out/share/themes
+    ./install.sh -d $out/share/themes
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Adwaita-based gtk+ theme with design influence from elementary OS and Vertex gtk+ theme";
+    homepage    = https://github.com/hrdwrrsk/adementary-theme;
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ dtzWill ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/data/themes/tetra/default.nix b/pkgs/data/themes/tetra/default.nix
deleted file mode 100644
index 2a7b6e595c45..000000000000
--- a/pkgs/data/themes/tetra/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, fetchFromGitHub, gtk3, sassc }:
-
-stdenv.mkDerivation rec {
-  pname = "tetra-gtk-theme";
-  version = "201905";
-
-  src = fetchFromGitHub {
-    owner  = "hrdwrrsk";
-    repo   = pname;
-    rev    = version;
-    sha256 = "1j2w8na564f5yjm5am7843hq5qk28h1rq8rcbak4xsygdc3lbsfi";
-  };
-
-  preBuild = ''
-    # Shut up inkscape's warnings
-    export HOME="$NIX_BUILD_ROOT"
-  '';
-
-  nativeBuildInputs = [ sassc ];
-  buildInputs = [ gtk3 ];
-
-  postPatch = "patchShebangs .";
-
-  installPhase = ''
-    mkdir -p $out/share/themes
-    ./install.sh -d $out/share/themes
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Adwaita-based gtk+ theme with design influence from elementary OS and Vertex gtk+ theme";
-    homepage    = https://github.com/hrdwrrsk/tetra-gtk-theme;
-    license     = licenses.gpl3;
-    maintainers = with maintainers; [ dtzWill ];
-    platforms   = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11c9a70ea26c..1a6e18507265 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16084,6 +16084,8 @@ in
 
   adapta-backgrounds = callPackage ../data/misc/adapta-backgrounds { };
 
+  adementary-theme = callPackage ../data/themes/adementary { };
+
   agave = callPackage ../data/fonts/agave { };
 
   aileron = callPackage ../data/fonts/aileron { };
@@ -16662,8 +16664,6 @@ in
 
   termtekst = callPackage ../misc/emulators/termtekst { };
 
-  tetra-gtk-theme = callPackage ../data/themes/tetra { };
-
   tex-gyre = callPackages ../data/fonts/tex-gyre { };
 
   tex-gyre-math = callPackages ../data/fonts/tex-gyre-math { };
