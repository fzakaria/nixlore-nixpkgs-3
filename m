From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] font-droid: init
Date: Wed, 09 Dec 2015 08:53:06 +0000
Message-ID: <11570.patch.ce158ad1c14c@nixpkgs.nixlore.dev>
In-Reply-To: <11570@nixpkgs.nixlore.dev>
References: <11570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11570/commits/ce158ad1c14c044c043fa787cd7018d915c58222
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/droid/sans-mono.nix | 36 +++++++++++++++++++++++++++++
 pkgs/data/fonts/droid/sans.nix      | 36 +++++++++++++++++++++++++++++
 pkgs/data/fonts/droid/serif.nix     | 36 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  4 ++++
 4 files changed, 112 insertions(+)
 create mode 100644 pkgs/data/fonts/droid/sans-mono.nix
 create mode 100644 pkgs/data/fonts/droid/sans.nix
 create mode 100644 pkgs/data/fonts/droid/serif.nix

diff --git a/pkgs/data/fonts/droid/sans-mono.nix b/pkgs/data/fonts/droid/sans-mono.nix
new file mode 100644
index 000000000000..9c45c8053f23
--- /dev/null
+++ b/pkgs/data/fonts/droid/sans-mono.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "font-droid-sans-mono";
+  buildInputs = [unzip];
+
+  src = fetchurl {
+    url = "http://www.fontsquirrel.com/fonts/download/droid-sans-mono";
+    sha256 = "0y6scc3y9hjcsvk71sxifrvkhm5w2cg3f09qhgv2zvbxw7j23s8r";
+  };
+
+  dontBuild = true;
+
+  sourceRoot = "./";
+
+  unpackCmd = ''
+     ${unzip}/bin/unzip $curSrc
+  '';
+
+  installPhase =
+    ''
+      mkdir -p $out/share/fonts/droid
+      cp *.ttf $out/share/fonts/droid
+    '';
+
+  meta = {
+    description = "Droid Sans Mono Font by Google Android";
+    homepage = [
+      http://www.fontsquirrel.com/fonts/list/foundry/google-android
+      http://www.droidfonts.com/droidfonts
+    ];
+    license = stdenv.lib.licenses.asf20;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [];
+  };
+}
diff --git a/pkgs/data/fonts/droid/sans.nix b/pkgs/data/fonts/droid/sans.nix
new file mode 100644
index 000000000000..99ad26040353
--- /dev/null
+++ b/pkgs/data/fonts/droid/sans.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "font-droid-sans";
+  buildInputs = [unzip];
+
+  src = fetchurl {
+    url = "http://www.fontsquirrel.com/fonts/download/droid-sans";
+    sha256 = "1zba46plg5sbp2y392zcpk3v7w03dcgkw8v6nk5d24dv27vk1k4g";
+  };
+
+  dontBuild = true;
+
+  sourceRoot = "./";
+
+  unpackCmd = ''
+     ${unzip}/bin/unzip $curSrc
+  '';
+
+  installPhase =
+    ''
+      mkdir -p $out/share/fonts/droid
+      cp *.ttf $out/share/fonts/droid
+    '';
+
+  meta = {
+    description = "Droid Sans Font by Google Android";
+    homepage = [
+      http://www.fontsquirrel.com/fonts/list/foundry/google-android
+      http://www.droidfonts.com/droidfonts
+    ];
+    license = stdenv.lib.licenses.asf20;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [];
+  };
+}
diff --git a/pkgs/data/fonts/droid/serif.nix b/pkgs/data/fonts/droid/serif.nix
new file mode 100644
index 000000000000..7a33c7a2178e
--- /dev/null
+++ b/pkgs/data/fonts/droid/serif.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "font-droid-serif";
+  buildInputs = [unzip];
+
+  src = fetchurl {
+    url = "http://www.fontsquirrel.com/fonts/download/droid-serif";
+    sha256 = "1drnz63bjc291gbd7dy5ycx9isx1ghmzbbghg716ghqgnjlyiw0c";
+  };
+
+  dontBuild = true;
+
+  sourceRoot = "./";
+
+  unpackCmd = ''
+     ${unzip}/bin/unzip $curSrc
+  '';
+
+  installPhase =
+    ''
+      mkdir -p $out/share/fonts/droid
+      cp *.ttf $out/share/fonts/droid
+    '';
+
+  meta = {
+    description = "Droid Serif Font by Google Android";
+    homepage = [
+      http://www.fontsquirrel.com/fonts/list/foundry/google-android
+      http://www.droidfonts.com/droidfonts
+    ];
+    license = stdenv.lib.licenses.asf20;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 648d2963976a..b1da98314366 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10749,6 +10749,10 @@ let
 
   font-awesome-ttf = callPackage ../data/fonts/font-awesome-ttf { };
 
+  font-droid-sans = callPackage ../data/fonts/droid/sans.nix { };
+  font-droid-sans-mono = callPackage ../data/fonts/droid/sans-mono.nix { };
+  font-droid-serif = callPackage ../data/fonts/droid/serif.nix { };
+
   freefont_ttf = callPackage ../data/fonts/freefont-ttf { };
 
   freepats = callPackage ../data/misc/freepats { };
