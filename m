From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] icingaweb2: migrate to by-name
Date: Mon, 13 Jul 2026 21:36:36 +0000
Message-ID: <541605.patch.45f978744ec5@nixpkgs.nixlore.dev>
In-Reply-To: <541605@nixpkgs.nixlore.dev>
References: <541605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541605/commits/45f978744ec5959df6b45c6cca7a14a060420ba5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icingaweb2/package.nix        | 48 +++++++++++++++++
 .../ic/icingaweb2/theme-april/default.nix     | 30 +++++++++++
 .../ic/icingaweb2/theme-lsd/default.nix       | 30 +++++++++++
 .../ic/icingaweb2/theme-particles/default.nix | 30 +++++++++++
 .../ic/icingaweb2/theme-snow/default.nix      | 36 +++++++++++++
 .../ic/icingaweb2/theme-spring/default.nix    | 30 +++++++++++
 .../ic/icingaweb2/theme-unicorn/default.nix   | 52 +++++++++++++++++++
 pkgs/servers/icingaweb2/default.nix           | 48 -----------------
 .../icingaweb2/theme-april/default.nix        | 30 -----------
 pkgs/servers/icingaweb2/theme-lsd/default.nix | 30 -----------
 .../icingaweb2/theme-particles/default.nix    | 30 -----------
 .../servers/icingaweb2/theme-snow/default.nix | 36 -------------
 .../icingaweb2/theme-spring/default.nix       | 30 -----------
 .../icingaweb2/theme-unicorn/default.nix      | 52 -------------------
 pkgs/top-level/all-packages.nix               | 11 ++--
 15 files changed, 261 insertions(+), 262 deletions(-)
 create mode 100644 pkgs/by-name/ic/icingaweb2/package.nix
 create mode 100644 pkgs/by-name/ic/icingaweb2/theme-april/default.nix
 create mode 100644 pkgs/by-name/ic/icingaweb2/theme-lsd/default.nix
 create mode 100644 pkgs/by-name/ic/icingaweb2/theme-particles/default.nix
 create mode 100644 pkgs/by-name/ic/icingaweb2/theme-snow/default.nix
 create mode 100644 pkgs/by-name/ic/icingaweb2/theme-spring/default.nix
 create mode 100644 pkgs/by-name/ic/icingaweb2/theme-unicorn/default.nix
 delete mode 100644 pkgs/servers/icingaweb2/default.nix
 delete mode 100644 pkgs/servers/icingaweb2/theme-april/default.nix
 delete mode 100644 pkgs/servers/icingaweb2/theme-lsd/default.nix
 delete mode 100644 pkgs/servers/icingaweb2/theme-particles/default.nix
 delete mode 100644 pkgs/servers/icingaweb2/theme-snow/default.nix
 delete mode 100644 pkgs/servers/icingaweb2/theme-spring/default.nix
 delete mode 100644 pkgs/servers/icingaweb2/theme-unicorn/default.nix

diff --git a/pkgs/by-name/ic/icingaweb2/package.nix b/pkgs/by-name/ic/icingaweb2/package.nix
new file mode 100644
index 000000000000..7f099e7f8928
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  php83,
+  nixosTests,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "icingaweb2";
+  version = "2.12.6";
+
+  src = fetchFromGitHub {
+    owner = "Icinga";
+    repo = "icingaweb2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iKxvrZcwzUoh+TVsmx8jVjwHeklT1+dqzhY4kBbOB8Q=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp -ra application bin etc library modules public schema $out
+    cp -ra doc $out/share
+
+    wrapProgram $out/bin/icingacli --prefix PATH : "${lib.makeBinPath [ php83 ]}"
+  '';
+
+  passthru.tests = { inherit (nixosTests) icingaweb2; };
+
+  meta = {
+    description = "Webinterface for Icinga 2";
+    longDescription = ''
+      A lightweight and extensible web interface to keep an eye on your environment.
+      Analyse problems and act on them.
+    '';
+    homepage = "https://www.icinga.com/products/icinga-web-2/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ helsinki-Jo ];
+    mainProgram = "icingacli";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ic/icingaweb2/theme-april/default.nix b/pkgs/by-name/ic/icingaweb2/theme-april/default.nix
new file mode 100644
index 000000000000..2e39cccf0b1f
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2/theme-april/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "icingaweb2-theme-april";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "Mikesch-mp";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0i1js2k47llzgmc77q9frvcmr02mqlhg0qhswx1486fvm6myxg0g";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r * "$out"
+  '';
+
+  meta = {
+    description = "Icingaweb2 theme for april fools";
+    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-april";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/ic/icingaweb2/theme-lsd/default.nix b/pkgs/by-name/ic/icingaweb2/theme-lsd/default.nix
new file mode 100644
index 000000000000..f824fc4ded10
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2/theme-lsd/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "icingaweb2-theme-lsd";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "Mikesch-mp";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "172y08sar4nbyv5pfq5chw8xa3b7fg1dacmsg778zky5zf49qz2w";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r * "$out"
+  '';
+
+  meta = {
+    description = "Psychedelic theme for IcingaWeb 2";
+    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-lsd";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/ic/icingaweb2/theme-particles/default.nix b/pkgs/by-name/ic/icingaweb2/theme-particles/default.nix
new file mode 100644
index 000000000000..20d631827d10
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2/theme-particles/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "icingaweb2-theme-particles";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Mikesch-mp";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0m6bbz191686k4djqbk8v0zcdm4cyi159jb3zwz7q295xbpi2vfy";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r * "$out"
+  '';
+
+  meta = {
+    description = "This theme adds a nice particle effect to the login screen of Icingaweb 2";
+    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-particles";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/ic/icingaweb2/theme-snow/default.nix b/pkgs/by-name/ic/icingaweb2/theme-snow/default.nix
new file mode 100644
index 000000000000..0fbcb9db63be
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2/theme-snow/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "icingaweb2-theme-snow";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Mikesch-mp";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1c974v85mbsis52y2knwzh33996q8sza7pqrcs6ydx033s0rxjrp";
+  };
+
+  patchPhase = ''
+    # Module info contains some fancy ascii art which breaks the module list
+
+    awk -i inplace 'BEGIN {empty=0;write=1;}{if ($0 == ""){empty++;};if(empty==2){write=0};if (write==1){print $0}}' module.info
+  '';
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r * "$out"
+  '';
+
+  meta = {
+    description = "Snow theme for Icingaweb 2";
+    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-snow";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/ic/icingaweb2/theme-spring/default.nix b/pkgs/by-name/ic/icingaweb2/theme-spring/default.nix
new file mode 100644
index 000000000000..5d69c27d7fc2
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2/theme-spring/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "icingaweb2-theme-spring";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Mikesch-mp";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "09v4871pndarhm2spxm9fdab58l5wj8m40kh53wvk1xc3g7pqki9";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r * "$out"
+  '';
+
+  meta = {
+    description = "Theme with some soft colors and nice background images loaded from unsplash.com";
+    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-spring";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/ic/icingaweb2/theme-unicorn/default.nix b/pkgs/by-name/ic/icingaweb2/theme-unicorn/default.nix
new file mode 100644
index 000000000000..7211114a9d98
--- /dev/null
+++ b/pkgs/by-name/ic/icingaweb2/theme-unicorn/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "icingaweb2-theme-unicorn";
+  version = "1.0.2";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "Mikesch-mp";
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "1qmcajdf0g70vp2avqa50lfrfigq22k91kggbgn5ablwyg9dki05";
+    })
+    (fetchurl {
+      url = "http://i.imgur.com/SCfMd.png";
+      sha256 = "1y6wqm1z6mn0a6jankd7pzqgi7zm5320kk6knvbv3qhzx2b74ypp";
+    })
+  ];
+
+  unpackPhase = ''
+    for src in $srcs; do
+      case $src in
+        *.png)
+          cp $src unicorn.png
+          ;;
+        *)
+          cp -r $src/* .
+          ;;
+      esac
+    done
+  '';
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r * "$out"
+    chmod 755 $out/public/img
+    cp unicorn.png "$out/public/img/unicorn.png"
+  '';
+
+  meta = {
+    description = "Unicorn theme for IcingaWeb 2";
+    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-unicorn";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
deleted file mode 100644
index 7f099e7f8928..000000000000
--- a/pkgs/servers/icingaweb2/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  php83,
-  nixosTests,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "icingaweb2";
-  version = "2.12.6";
-
-  src = fetchFromGitHub {
-    owner = "Icinga";
-    repo = "icingaweb2";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-iKxvrZcwzUoh+TVsmx8jVjwHeklT1+dqzhY4kBbOB8Q=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp -ra application bin etc library modules public schema $out
-    cp -ra doc $out/share
-
-    wrapProgram $out/bin/icingacli --prefix PATH : "${lib.makeBinPath [ php83 ]}"
-  '';
-
-  passthru.tests = { inherit (nixosTests) icingaweb2; };
-
-  meta = {
-    description = "Webinterface for Icinga 2";
-    longDescription = ''
-      A lightweight and extensible web interface to keep an eye on your environment.
-      Analyse problems and act on them.
-    '';
-    homepage = "https://www.icinga.com/products/icinga-web-2/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ helsinki-Jo ];
-    mainProgram = "icingacli";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/servers/icingaweb2/theme-april/default.nix b/pkgs/servers/icingaweb2/theme-april/default.nix
deleted file mode 100644
index 2e39cccf0b1f..000000000000
--- a/pkgs/servers/icingaweb2/theme-april/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "icingaweb2-theme-april";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "Mikesch-mp";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0i1js2k47llzgmc77q9frvcmr02mqlhg0qhswx1486fvm6myxg0g";
-  };
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -r * "$out"
-  '';
-
-  meta = {
-    description = "Icingaweb2 theme for april fools";
-    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-april";
-    license = lib.licenses.publicDomain;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/servers/icingaweb2/theme-lsd/default.nix b/pkgs/servers/icingaweb2/theme-lsd/default.nix
deleted file mode 100644
index f824fc4ded10..000000000000
--- a/pkgs/servers/icingaweb2/theme-lsd/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "icingaweb2-theme-lsd";
-  version = "1.0.3";
-
-  src = fetchFromGitHub {
-    owner = "Mikesch-mp";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "172y08sar4nbyv5pfq5chw8xa3b7fg1dacmsg778zky5zf49qz2w";
-  };
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -r * "$out"
-  '';
-
-  meta = {
-    description = "Psychedelic theme for IcingaWeb 2";
-    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-lsd";
-    license = lib.licenses.publicDomain;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/servers/icingaweb2/theme-particles/default.nix b/pkgs/servers/icingaweb2/theme-particles/default.nix
deleted file mode 100644
index 20d631827d10..000000000000
--- a/pkgs/servers/icingaweb2/theme-particles/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "icingaweb2-theme-particles";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "Mikesch-mp";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0m6bbz191686k4djqbk8v0zcdm4cyi159jb3zwz7q295xbpi2vfy";
-  };
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -r * "$out"
-  '';
-
-  meta = {
-    description = "This theme adds a nice particle effect to the login screen of Icingaweb 2";
-    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-particles";
-    license = lib.licenses.publicDomain;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/servers/icingaweb2/theme-snow/default.nix b/pkgs/servers/icingaweb2/theme-snow/default.nix
deleted file mode 100644
index 0fbcb9db63be..000000000000
--- a/pkgs/servers/icingaweb2/theme-snow/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "icingaweb2-theme-snow";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "Mikesch-mp";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1c974v85mbsis52y2knwzh33996q8sza7pqrcs6ydx033s0rxjrp";
-  };
-
-  patchPhase = ''
-    # Module info contains some fancy ascii art which breaks the module list
-
-    awk -i inplace 'BEGIN {empty=0;write=1;}{if ($0 == ""){empty++;};if(empty==2){write=0};if (write==1){print $0}}' module.info
-  '';
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -r * "$out"
-  '';
-
-  meta = {
-    description = "Snow theme for Icingaweb 2";
-    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-snow";
-    license = lib.licenses.publicDomain;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/servers/icingaweb2/theme-spring/default.nix b/pkgs/servers/icingaweb2/theme-spring/default.nix
deleted file mode 100644
index 5d69c27d7fc2..000000000000
--- a/pkgs/servers/icingaweb2/theme-spring/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "icingaweb2-theme-spring";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "Mikesch-mp";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "09v4871pndarhm2spxm9fdab58l5wj8m40kh53wvk1xc3g7pqki9";
-  };
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -r * "$out"
-  '';
-
-  meta = {
-    description = "Theme with some soft colors and nice background images loaded from unsplash.com";
-    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-spring";
-    license = lib.licenses.publicDomain;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/servers/icingaweb2/theme-unicorn/default.nix b/pkgs/servers/icingaweb2/theme-unicorn/default.nix
deleted file mode 100644
index 7211114a9d98..000000000000
--- a/pkgs/servers/icingaweb2/theme-unicorn/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "icingaweb2-theme-unicorn";
-  version = "1.0.2";
-
-  srcs = [
-    (fetchFromGitHub {
-      owner = "Mikesch-mp";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "1qmcajdf0g70vp2avqa50lfrfigq22k91kggbgn5ablwyg9dki05";
-    })
-    (fetchurl {
-      url = "http://i.imgur.com/SCfMd.png";
-      sha256 = "1y6wqm1z6mn0a6jankd7pzqgi7zm5320kk6knvbv3qhzx2b74ypp";
-    })
-  ];
-
-  unpackPhase = ''
-    for src in $srcs; do
-      case $src in
-        *.png)
-          cp $src unicorn.png
-          ;;
-        *)
-          cp -r $src/* .
-          ;;
-      esac
-    done
-  '';
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -r * "$out"
-    chmod 755 $out/public/img
-    cp unicorn.png "$out/public/img/unicorn.png"
-  '';
-
-  meta = {
-    description = "Unicorn theme for IcingaWeb 2";
-    homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-unicorn";
-    license = lib.licenses.publicDomain;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..fb868695663f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6599,13 +6599,12 @@ with pkgs;
 
   _surrealdbPackage = ../by-name/su/surrealdb/package.nix;
 
-  icingaweb2 = callPackage ../servers/icingaweb2 { };
   icingaweb2Modules = recurseIntoAttrs {
-    theme-april = callPackage ../servers/icingaweb2/theme-april { };
-    theme-lsd = callPackage ../servers/icingaweb2/theme-lsd { };
-    theme-particles = callPackage ../servers/icingaweb2/theme-particles { };
-    theme-snow = callPackage ../servers/icingaweb2/theme-snow { };
-    theme-spring = callPackage ../servers/icingaweb2/theme-spring { };
+    theme-april = callPackage ../by-name/ic/icingaweb2/theme-april { };
+    theme-lsd = callPackage ../by-name/ic/icingaweb2/theme-lsd { };
+    theme-particles = callPackage ../by-name/ic/icingaweb2/theme-particles { };
+    theme-snow = callPackage ../by-name/ic/icingaweb2/theme-snow { };
+    theme-spring = callPackage ../by-name/ic/icingaweb2/theme-spring { };
   };
 
   inspircdMinimal = inspircd.override { extraModules = [ ]; };
