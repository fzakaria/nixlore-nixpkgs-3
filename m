From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weechat: migrate to by-name and update recurseintoAttrs paths
Date: Sun, 13 Dec 2026 15:19:23 +0000
Message-ID: <601894.patch.cb0e1823361b@nixpkgs.nixlore.dev>
In-Reply-To: <601894@nixpkgs.nixlore.dev>
References: <601894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601894/commits/cb0e1823361b0c7b2803f5c06be0fc48dcc686b3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/default.nix        | 211 -----------------
 .../irc/weechat/scripts/autosort/default.nix  |  34 ---
 .../scripts/buffer_autoset/default.nix        |  31 ---
 .../scripts/colorize_nicks/default.nix        |  34 ---
 .../irc/weechat/scripts/default.nix           |  39 ----
 .../irc/weechat/scripts/edit/default.nix      |  36 ---
 .../irc/weechat/scripts/highmon/default.nix   |  36 ---
 .../irc/weechat/scripts/multiline/default.nix |  45 ----
 .../weechat/scripts/multiline/libpath.patch   |   9 -
 .../irc/weechat/scripts/url_hint/default.nix  |  33 ---
 .../irc/weechat/scripts/wee-slack/default.nix |  55 -----
 .../weechat/scripts/wee-slack/libpath.patch   |  13 --
 .../scripts/wee-slack/load_weemoji_path.patch |  25 --
 .../scripts/weechat-autosort/default.nix      |  29 ---
 .../weechat/scripts/weechat-go/default.nix    |  31 ---
 .../weechat/scripts/weechat-grep/default.nix  |  33 ---
 .../scripts/weechat-matrix/default.nix        | 108 ---------
 .../scripts/weechat-notify-send/default.nix   |  36 ---
 .../weechat/scripts/weechat-otr/default.nix   |  92 --------
 .../weechat/scripts/weechat-otr/libpath.patch |  13 --
 .../weechat/scripts/zncplayback/default.nix   |  32 ---
 .../networking/irc/weechat/wrapper.nix        | 130 -----------
 pkgs/by-name/we/weechat-unwrapped/package.nix | 213 ++++++++++++++++++
 .../scripts/autosort/default.nix              |  34 +++
 .../scripts/buffer_autoset/default.nix        |  31 +++
 .../scripts/colorize_nicks/default.nix        |  34 +++
 .../we/weechat-unwrapped/scripts/default.nix  |  39 ++++
 .../scripts/edit/default.nix                  |  36 +++
 .../scripts/highmon/default.nix               |  36 +++
 .../scripts/multiline/default.nix             |  45 ++++
 .../scripts/multiline/libpath.patch           |   9 +
 .../scripts/url_hint/default.nix              |  33 +++
 .../scripts/wee-slack/default.nix             |  55 +++++
 .../scripts/wee-slack/libpath.patch           |  13 ++
 .../scripts/wee-slack/load_weemoji_path.patch |  25 ++
 .../scripts/weechat-autosort/default.nix      |  29 +++
 .../scripts/weechat-go/default.nix            |  31 +++
 .../scripts/weechat-grep/default.nix          |  33 +++
 .../scripts/weechat-matrix/default.nix        | 108 +++++++++
 .../scripts/weechat-notify-send/default.nix   |  36 +++
 .../scripts/weechat-otr/default.nix           |  92 ++++++++
 .../scripts/weechat-otr/libpath.patch         |  13 ++
 .../scripts/zncplayback/default.nix           |  32 +++
 pkgs/by-name/we/weechat-unwrapped/wrapper.nix | 130 +++++++++++
 pkgs/top-level/all-packages.nix               |   9 +-
 45 files changed, 1109 insertions(+), 1112 deletions(-)
 delete mode 100644 pkgs/applications/networking/irc/weechat/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/autosort/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/buffer_autoset/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/highmon/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/multiline/libpath.patch
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/url_hint/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/wee-slack/libpath.patch
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/wee-slack/load_weemoji_path.patch
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-otr/libpath.patch
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/wrapper.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/package.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/autosort/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/buffer_autoset/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/colorize_nicks/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/edit/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/highmon/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/multiline/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/multiline/libpath.patch
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/url_hint/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/libpath.patch
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/load_weemoji_path.patch
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/weechat-autosort/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/weechat-go/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/weechat-grep/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/weechat-matrix/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/weechat-notify-send/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/weechat-otr/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/weechat-otr/libpath.patch
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/scripts/zncplayback/default.nix
 create mode 100644 pkgs/by-name/we/weechat-unwrapped/wrapper.nix

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
deleted file mode 100644
index 5dd894a41e36..000000000000
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ /dev/null
@@ -1,211 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  lib,
-  ncurses,
-  openssl,
-  cjson,
-  enchant,
-  gnutls,
-  gettext,
-  zlib,
-  curl,
-  pkg-config,
-  libgcrypt,
-  cmake,
-  libresolv,
-  libiconv,
-  asciidoctor, # manpages
-  enableTests ? !stdenv.hostPlatform.isDarwin,
-  cpputest,
-  guileSupport ? true,
-  guile,
-  luaSupport ? true,
-  lua5_3,
-  perlSupport ? true,
-  perl,
-  pythonSupport ? true,
-  python3Packages,
-  rubySupport ? true,
-  ruby,
-  tclSupport ? true,
-  tcl,
-  phpSupport ? !stdenv.hostPlatform.isDarwin,
-  php,
-  systemdLibs,
-  libxml2,
-  pcre2,
-  libargon2,
-  extraBuildInputs ? [ ],
-  writeScript,
-  versionCheckHook,
-}:
-
-let
-  inherit (python3Packages) python;
-  php-embed = php.override {
-    embedSupport = true;
-    apxs2Support = false;
-  };
-  plugins = [
-    {
-      name = "perl";
-      enabled = perlSupport;
-      cmakeFlag = "ENABLE_PERL";
-      buildInputs = [ perl ];
-    }
-    {
-      name = "tcl";
-      enabled = tclSupport;
-      cmakeFlag = "ENABLE_TCL";
-      buildInputs = [ tcl ];
-    }
-    {
-      name = "ruby";
-      enabled = rubySupport;
-      cmakeFlag = "ENABLE_RUBY";
-      buildInputs = [ ruby ];
-    }
-    {
-      name = "guile";
-      enabled = guileSupport;
-      cmakeFlag = "ENABLE_GUILE";
-      buildInputs = [ guile ];
-    }
-    {
-      name = "lua";
-      enabled = luaSupport;
-      cmakeFlag = "ENABLE_LUA";
-      buildInputs = [ lua5_3 ];
-    }
-    {
-      name = "python";
-      enabled = pythonSupport;
-      cmakeFlag = "ENABLE_PYTHON3";
-      buildInputs = [ python ];
-    }
-    {
-      name = "php";
-      enabled = phpSupport;
-      cmakeFlag = "ENABLE_PHP";
-      buildInputs = [
-        php-embed.unwrapped.dev
-        libxml2
-        pcre2
-        libargon2
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
-    }
-  ];
-  enabledPlugins = builtins.filter (p: p.enabled) plugins;
-
-in
-
-assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
-
-stdenv.mkDerivation rec {
-  pname = "weechat";
-  version = "4.10.6";
-
-  src = fetchurl {
-    url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-kUJjeS5mklLgwL4PTWcaGCk078K+SrcVduWtdTy8Sgk=";
-  };
-
-  patches = [
-    # https://github.com/weechat/weechat/issues/2031
-    (fetchpatch {
-      url = "https://github.com/weechat/weechat/commit/b457688b41e429372a3dac64efd2534fdf4b2f73.patch";
-      excludes = [ "CHANGELOG.md" ];
-      hash = "sha256-3UBsAsAVWDnaQ9RSxJkg8+MYTXyoM4l46b56BW7wzuY=";
-    })
-  ];
-
-  outputs = [
-    "out"
-    "man"
-  ]
-  ++ map (p: p.name) enabledPlugins;
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_MAN" true)
-    (lib.cmakeBool "ENABLE_DOC" true)
-    (lib.cmakeBool "ENABLE_DOC_INCOMPLETE" true)
-    (lib.cmakeBool "ENABLE_TESTS" enableTests)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeFeature "ICONV_LIBRARY" "${libiconv}/lib/libiconv.dylib")
-  ]
-  ++ map (p: lib.cmakeBool p.cmakeFlag p.enabled) plugins;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    asciidoctor
-  ]
-  ++ lib.optionals enableTests [ cpputest ];
-
-  buildInputs = [
-    ncurses
-    openssl
-    cjson
-    enchant
-    gnutls
-    gettext
-    zlib
-    curl
-    libgcrypt
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libresolv
-  ]
-  ++ lib.concatMap (p: p.buildInputs) enabledPlugins
-  ++ extraBuildInputs;
-
-  env.NIX_CFLAGS_COMPILE =
-    "-I${python}/include/${python.libPrefix}"
-    # Fix '_res_9_init: undefined symbol' error
-    + (lib.optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT=1 -lresolv");
-
-  postInstall = ''
-    for p in ${lib.concatMapStringsSep " " (p: p.name) enabledPlugins}; do
-      from=$out/lib/weechat/plugins/$p.so
-      to=''${!p}/lib/weechat/plugins/$p.so
-      mkdir -p $(dirname $to)
-      mv $from $to
-    done
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  passthru.updateScript = writeScript "update-weechat" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p coreutils gawk git gnugrep common-updater-scripts
-    set -eu -o pipefail
-
-    version="$(git ls-remote --refs https://github.com/weechat/weechat | \
-      awk '{ print $2 }' | \
-      grep "refs/tags/v" | \
-      sed -E -e 's,refs/tags/v(.*)$,\1,' | \
-      sort --version-sort --reverse | \
-      head -n1)"
-    update-source-version weechat-unwrapped "$version"
-  '';
-
-  meta = {
-    homepage = "https://weechat.org/";
-    changelog = "https://github.com/weechat/weechat/releases/tag/v${version}";
-    description = "Fast, light and extensible chat client";
-    longDescription = ''
-      You can find more documentation as to how to customize this package
-      (e.g. adding python modules for scripts that would require them, etc.)
-      on https://nixos.org/nixpkgs/manual/#sec-weechat .
-    '';
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ abbe ];
-    mainProgram = "weechat";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/autosort/default.nix b/pkgs/applications/networking/irc/weechat/scripts/autosort/default.nix
deleted file mode 100644
index 38773bfb9cb8..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/autosort/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  weechat,
-}:
-
-stdenv.mkDerivation {
-  pname = "weechat-autosort";
-  version = "3.10";
-
-  src = fetchurl {
-    url = "https://github.com/weechat/scripts/raw/13aef991ca879fc0ff116874a45b09bc2db10607/python/autosort.py";
-    hash = "sha256-xuZUssjGd0l7lCx96d0V8LL+0O3zIxYlWMoDsdzwMf4=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp $src $out/share/autosort.py
-  '';
-
-  passthru = {
-    scripts = [ "autosort.py" ];
-  };
-
-  meta = {
-    inherit (weechat.meta) platforms;
-    description = "autosort automatically keeps your buffers sorted and grouped by server";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ flokli ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/buffer_autoset/default.nix b/pkgs/applications/networking/irc/weechat/scripts/buffer_autoset/default.nix
deleted file mode 100644
index e7c4a0adce79..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/buffer_autoset/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  weechat,
-}:
-
-stdenv.mkDerivation {
-  pname = "buffer_autoset";
-  version = "1.2";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/weechat/scripts/2b308b44df39ba6563d02b2bcd40c384ec2777dc/python/buffer_autoset.py";
-    hash = "sha256-IdIe3/ndXX3LKt1JoYhQIdlNDxl9KW5kwKvJeJ0eVDM=";
-  };
-
-  dontUnpack = true;
-
-  passthru.scripts = [ "buffer_autoset.py" ];
-
-  installPhase = ''
-    install -D $src $out/share/buffer_autoset.py
-  '';
-
-  meta = {
-    inherit (weechat.meta) platforms;
-    description = "WeeChat script which auto-set buffer properties when a buffer is opened";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ govanify ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
deleted file mode 100644
index e3553316649d..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  weechat,
-}:
-
-stdenv.mkDerivation {
-  pname = "weechat-colorize_nicks";
-  version = "27";
-
-  src = fetchurl {
-    url = "https://github.com/weechat/scripts/raw/bc8a9051800779a036ba11689a277cd5f03657b2/python/colorize_nicks.py";
-    hash = "sha256-umuxcwoTm60vqrVC3h3V+qwbQaUOKoOjDCf4vRHyKkI=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp $src $out/share/colorize_nicks.py
-  '';
-
-  passthru = {
-    scripts = [ "colorize_nicks.py" ];
-  };
-
-  meta = {
-    inherit (weechat.meta) platforms;
-    description = "Use the weechat nick colors in the chat area";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ qyliss ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/default.nix b/pkgs/applications/networking/irc/weechat/scripts/default.nix
deleted file mode 100644
index 251c662ad51f..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  callPackage,
-  perlPackages,
-  python3Packages,
-}:
-
-{
-  autosort = callPackage ./autosort { };
-
-  colorize_nicks = callPackage ./colorize_nicks { };
-
-  edit = callPackage ./edit { };
-
-  multiline = callPackage ./multiline {
-    inherit (perlPackages) PodParser;
-  };
-
-  url_hint = callPackage ./url_hint { };
-
-  weechat-grep = callPackage ./weechat-grep { };
-
-  weechat-matrix = python3Packages.callPackage ./weechat-matrix { };
-
-  weechat-notify-send = python3Packages.callPackage ./weechat-notify-send { };
-
-  wee-slack = callPackage ./wee-slack { };
-
-  weechat-autosort = callPackage ./weechat-autosort { };
-
-  weechat-otr = callPackage ./weechat-otr { };
-
-  weechat-go = callPackage ./weechat-go { };
-
-  buffer_autoset = callPackage ./buffer_autoset { };
-
-  highmon = callPackage ./highmon { };
-
-  zncplayback = callPackage ./zncplayback { };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix b/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
deleted file mode 100644
index dbdd7c8152c7..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  weechat,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "edit-weechat";
-  version = "1.0.2";
-
-  src = fetchFromGitHub {
-    owner = "keith";
-    repo = "edit-weechat";
-    rev = version;
-    hash = "sha256-3Bgd0ueiQYfhGHyUxwyNIalGN6lsCLayuRTODijIgug=";
-  };
-
-  dontBuild = true;
-
-  passthru.scripts = [ "edit.py" ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D edit.py $out/share/edit.py
-    runHook postInstall
-  '';
-
-  meta = {
-    inherit (weechat.meta) platforms;
-    description = "This simple weechat plugin allows you to compose messages in your $EDITOR";
-    homepage = "https://github.com/keith/edit-weechat";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ eraserhd ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/highmon/default.nix b/pkgs/applications/networking/irc/weechat/scripts/highmon/default.nix
deleted file mode 100644
index 4d5b75234b5a..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/highmon/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  weechat,
-}:
-
-stdenv.mkDerivation {
-  pname = "highmon";
-  version = "2.7";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/KenjiE20/highmon/182e67d070c75efc81999e68c2ac7fdfe44d2872/highmon.pl";
-    hash = "sha256-OfKhEmZJ31Cooh5bsLS8m6shTXekJGzFZYOKsJj+b+8=";
-  };
-
-  dontUnpack = true;
-
-  passthru.scripts = [ "highmon.pl" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D $src $out/share/highmon.pl
-
-    runHook postInstall
-  '';
-
-  meta = {
-    inherit (weechat.meta) platforms;
-    homepage = "https://github.com/KenjiE20/highmon/";
-    description = "WeeChat script that adds 'Highlight Monitor'";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ govanify ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix b/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
deleted file mode 100644
index 6e50b3a3bace..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  replaceVars,
-  PodParser,
-}:
-
-stdenv.mkDerivation {
-  pname = "multiline";
-  version = "0.6.4";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/weechat/scripts/5f073d966e98d54344a91be4f5afc0ec9e2697dc/perl/multiline.pl";
-    hash = "sha256-TXbU2Q7Tm8iTwOQqrWpqHXuKrjoBFLyUWRsH+TsR9Lo=";
-  };
-
-  dontUnpack = true;
-  prePatch = ''
-    cp $src multiline.pl
-  '';
-
-  patches = [
-    # The script requires a special Perl environment.
-    (replaceVars ./libpath.patch {
-      env = PodParser;
-    })
-  ];
-
-  passthru.scripts = [ "multiline.pl" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D multiline.pl $out/share/multiline.pl
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Multi-line edit box";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/multiline/libpath.patch b/pkgs/applications/networking/irc/weechat/scripts/multiline/libpath.patch
deleted file mode 100644
index 34299f20d8c2..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/multiline/libpath.patch
+++ /dev/null
@@ -1,9 +0,0 @@
-diff --git a/multiline.pl b/multiline.pl
-index 54474d4..42fbef8 100644
---- a/multiline.pl
-+++ b/multiline.pl
-@@ -1,3 +1,4 @@
-+use lib '@env@/lib/perl5/site_perl';
- use strict; use warnings;
- $INC{'Encode/ConfigLocal.pm'}=1;
- require Encode;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/url_hint/default.nix b/pkgs/applications/networking/irc/weechat/scripts/url_hint/default.nix
deleted file mode 100644
index 832b3378cc6a..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/url_hint/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  weechat,
-}:
-
-stdenv.mkDerivation {
-  pname = "url_hint";
-  version = "0.8";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/weechat/scripts/10671d785ea3f9619d0afd0d7a1158bfa4ee3938/python/url_hint.py";
-    hash = "sha256-Ws9BJvs6kEO4yF0MMQb6C7SBqKGu0dkWBhB7cvBMhSs=";
-  };
-
-  dontUnpack = true;
-
-  passthru.scripts = [ "url_hint.py" ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D $src $out/share/url_hint.py
-    runHook postInstall
-  '';
-
-  meta = {
-    inherit (weechat.meta) platforms;
-    description = "WeeChat URL opening script";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ eraserhd ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix b/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix
deleted file mode 100644
index 907be0dd6962..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  replaceVars,
-  buildEnv,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-stdenv.mkDerivation {
-  pname = "wee-slack";
-  version = "2.11.0-unstable-2026-01-07";
-
-  src = fetchFromGitHub {
-    repo = "wee-slack";
-    owner = "wee-slack";
-    rev = "08a9cd05d482772e79d879e0b99ddd66a94d979d";
-    hash = "sha256-9S8XI+ZSzXcWOQbH6hxZ3N8VEczRE0+xxh5w9dqTL00=";
-  };
-
-  patches = [
-    (replaceVars ./libpath.patch {
-      env = "${
-        buildEnv {
-          name = "wee-slack-env";
-          paths = with python3Packages; [
-            websocket-client
-          ];
-        }
-      }/${python3Packages.python.sitePackages}";
-    })
-    ./load_weemoji_path.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace wee_slack.py --subst-var out
-  '';
-
-  passthru.scripts = [ "wee_slack.py" ];
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp wee_slack.py $out/share/wee_slack.py
-    install -D -m 0444 weemoji.json $out/share/wee-slack/weemoji.json
-  '';
-
-  meta = {
-    homepage = "https://github.com/wee-slack/wee-slack";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    description = ''
-      A WeeChat plugin for Slack.com. Synchronizes read markers, provides typing notification, search, etc..
-    '';
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/libpath.patch b/pkgs/applications/networking/irc/weechat/scripts/wee-slack/libpath.patch
deleted file mode 100644
index a6e38c16fb14..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/libpath.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/wee_slack.py b/wee_slack.py
-index e4716b4..f673b7c 100644
---- a/wee_slack.py
-+++ b/wee_slack.py
-@@ -31,6 +31,8 @@ import string
- # See https://github.com/numpy/numpy/issues/11925
- sys.modules["numpy"] = None
- 
-+sys.path.append('@env@')
-+
- from websocket import (  # noqa: E402
-     ABNF,
-     create_connection,
diff --git a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/load_weemoji_path.patch b/pkgs/applications/networking/irc/weechat/scripts/wee-slack/load_weemoji_path.patch
deleted file mode 100644
index 1e97dc32fa65..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/load_weemoji_path.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/wee_slack.py b/wee_slack.py
-index e4716b4..ffd122d 100644
---- a/wee_slack.py
-+++ b/wee_slack.py
-@@ -6092,19 +6092,7 @@ def create_slack_debug_buffer():
- 
- def load_emoji():
-     try:
--        weechat_dir = w.info_get("weechat_data_dir", "") or w.info_get(
--            "weechat_dir", ""
--        )
--        weechat_sharedir = w.info_get("weechat_sharedir", "")
--        local_weemoji, global_weemoji = (
--            "{}/weemoji.json".format(path) for path in (weechat_dir, weechat_sharedir)
--        )
--        path = (
--            global_weemoji
--            if os.path.exists(global_weemoji) and not os.path.exists(local_weemoji)
--            else local_weemoji
--        )
--        with open(path, "r") as ef:
-+        with open("@out@/share/wee-slack/weemoji.json", "r") as ef:
-             emojis = json.loads(ef.read())
-             if "emoji" in emojis:
-                 print_error(
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
deleted file mode 100644
index 509d8149f252..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "weechat-autosort";
-  version = "3.9";
-
-  src = fetchFromGitHub {
-    owner = "de-vri-es";
-    repo = "weechat-autosort";
-    rev = "d62fa8633015ebc2676060fcdae88c402977be46";
-    hash = "sha256-doYDRIWiuHam2i3r3J3BZuWEhopoN4jms/xPXGyypok=";
-  };
-
-  passthru.scripts = [ "autosort.py" ];
-  installPhase = ''
-    install -D autosort.py $out/share/autosort.py
-  '';
-
-  meta = {
-    description = "Autosort is a weechat script to automatically or manually keep your buffers sorted";
-    homepage = "https://github.com/de-vri-es/weechat-autosort";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ flokli ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
deleted file mode 100644
index 681264e4c829..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  weechat,
-}:
-
-stdenv.mkDerivation {
-  pname = "weechat-go";
-  version = "2.7";
-
-  src = fetchurl {
-    url = "https://github.com/weechat/scripts/raw/414cff3ee605ba204b607742430a21443c035b08/python/go.py";
-    hash = "sha256-lbMy+yru5od+NRV4sCYlhCImVeEqwBkX/548HOR1yy4=";
-  };
-
-  dontUnpack = true;
-
-  passthru.scripts = [ "go.py" ];
-
-  installPhase = ''
-    install -D $src $out/share/go.py
-  '';
-
-  meta = {
-    inherit (weechat.meta) platforms;
-    description = "WeeChat script to quickly jump to different buffers";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ govanify ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
deleted file mode 100644
index d8993c72a205..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation {
-  pname = "weechat-grep";
-  version = "0.8.6";
-
-  src = fetchurl {
-    url = "https://github.com/weechat/scripts/raw/1e3caac903e0d7873ca76ae7d2451ba5493661de/python/grep.py";
-    hash = "sha256-qxa3HxvoLhGffnfXVCrvRWE5h9vHsXuegPx6hYJ5WV0=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp $src $out/share/grep.py
-  '';
-
-  passthru = {
-    scripts = [ "grep.py" ];
-  };
-
-  meta = {
-    description = "Search in Weechat buffers and logs (for Weechat 0.3.*)";
-    homepage = "https://github.com/weechat/scripts/blob/master/python/grep.py";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ flokli ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
deleted file mode 100644
index 24c15c5fbe69..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  buildPythonPackage,
-  lib,
-  python,
-  fetchFromGitHub,
-  fetchpatch,
-  pyopenssl,
-  webcolors,
-  future,
-  atomicwrites,
-  attrs,
-  logbook,
-  pygments,
-  matrix-nio,
-  aiohttp,
-  requests,
-}:
-
-let
-  scriptPython = python.withPackages (
-    ps: with ps; [
-      aiohttp
-      requests
-      python-magic
-    ]
-  );
-
-  version = "0.3.0";
-in
-buildPythonPackage {
-  pname = "weechat-matrix";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "poljar";
-    repo = "weechat-matrix";
-    rev = version;
-    hash = "sha256-o4kgneszVLENG167nWnk2FxM+PsMzi+PSyMUMIktZcc=";
-  };
-
-  patches = [
-    # server: remove set_npn_protocols()
-    (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/poljar/weechat-matrix/pull/309.patch";
-      hash = "sha256-Grdht+TOFvCYRpL7uhPivqL7YzLoNVF3iQNHgbv1Te0=";
-    })
-    # Fix compatibility with matrix-nio 0.21
-    (fetchpatch {
-      url = "https://github.com/poljar/weechat-matrix/commit/feae9fda26ea9de98da9cd6733980a203115537e.patch";
-      hash = "sha256-MAfxJ85dqz5PNwp/GJdHA2VvXVdWh+Ayx5g0oHiw9rs=";
-      includes = [ "matrix/config.py" ];
-    })
-  ];
-
-  propagatedBuildInputs = [
-    pyopenssl
-    webcolors
-    future
-    atomicwrites
-    attrs
-    logbook
-    pygments
-    (matrix-nio.override { withVodozemac = true; })
-    aiohttp
-    requests
-  ];
-
-  passthru.scripts = [ "matrix.py" ];
-
-  dontBuild = true;
-  doCheck = false;
-
-  pyproject = false;
-
-  installPhase = ''
-    mkdir -p $out/share $out/bin
-    cp main.py $out/share/matrix.py
-
-    cp contrib/matrix_upload.py $out/bin/matrix_upload
-    cp contrib/matrix_decrypt.py $out/bin/matrix_decrypt
-    cp contrib/matrix_sso_helper.py $out/bin/matrix_sso_helper
-    substituteInPlace $out/bin/matrix_upload \
-      --replace-fail '/usr/bin/env -S python3' '${scriptPython}/bin/python'
-    substituteInPlace $out/bin/matrix_sso_helper \
-      --replace-fail '/usr/bin/env -S python3' '${scriptPython}/bin/python'
-    substituteInPlace $out/bin/matrix_decrypt \
-      --replace-fail '/usr/bin/env python3' '${scriptPython}/bin/python'
-
-    mkdir -p $out/${python.sitePackages}
-    cp -r matrix $out/${python.sitePackages}/matrix
-  '';
-
-  dontPatchShebangs = true;
-  postFixup = ''
-    addToSearchPath program_PYTHONPATH $out/${python.sitePackages}
-    patchPythonScript $out/share/matrix.py
-    substituteInPlace $out/${python.sitePackages}/matrix/server.py --replace-fail \"matrix_sso_helper\" \"$out/bin/matrix_sso_helper\"
-    substituteInPlace $out/${python.sitePackages}/matrix/uploads.py --replace-fail \"matrix_upload\" \"$out/bin/matrix_upload\"
-  '';
-
-  meta = {
-    description = "Python plugin for Weechat that lets Weechat communicate over the Matrix protocol";
-    homepage = "https://github.com/poljar/weechat-matrix";
-    license = lib.licenses.isc;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tilpner ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
deleted file mode 100644
index 6c6c69ab3ac1..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libnotify,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "weechat-notify-send";
-  version = "0.10";
-
-  src = fetchFromGitHub {
-    owner = "s3rvac";
-    repo = "weechat-notify-send";
-    rev = "v${version}";
-    hash = "sha256-7uw0IdRSxhPrLqdgECKB9eOrtFj+2HTILBhakKiRuNQ=";
-  };
-
-  passthru.scripts = [ "notify_send.py" ];
-
-  dontBuild = true;
-  doCheck = false;
-
-  installPhase = ''
-    install -D notify_send.py $out/share/notify_send.py
-    substituteInPlace $out/share/notify_send.py \
-      --replace "'notify-send'" "'${libnotify}/bin/notify-send'"
-  '';
-
-  meta = {
-    description = "WeeChat script that sends highlight and message notifications through notify-send";
-    homepage = "https://github.com/s3rvac/weechat-notify-send";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tobim ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
deleted file mode 100644
index ba55ce5f32fb..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  replaceVars,
-  buildEnv,
-  fetchgit,
-  fetchFromGitHub,
-  python3Packages,
-  gmp,
-}:
-
-let
-  # pure-python-otr (potr) requires an older version of pycrypto, which is
-  # not compatible with pycryptodome. Therefore, the latest patched version
-  # of pycrypto will be fetched from the Debian project.
-  # https://security-tracker.debian.org/tracker/source-package/python-crypto
-
-  pycrypto = python3Packages.buildPythonPackage rec {
-    pname = "pycrypto";
-    version = "2.6.1-13.1";
-    format = "setuptools";
-
-    src = fetchgit {
-      url = "https://salsa.debian.org/sramacher/python-crypto.git";
-      rev = "debian/${version}";
-      hash = "sha256-ThQ9LgYvuWhxNmtO1Z461TE9j/pwOlhsBvPR+GjFUNU=";
-    };
-
-    postPatch = ''
-      for p in debian/patches/*.patch; do
-        patch -p1 < "$p"
-      done
-    '';
-
-    buildInputs = [ gmp ];
-
-    # Tests are relying on old Python 2 modules.
-    doCheck = false;
-
-    preConfigure = ''
-      sed -i 's,/usr/include,/no-such-dir,' configure
-      sed -i "s!,'/usr/include/'!!" setup.py
-    '';
-  };
-
-  potr = python3Packages.potr.overridePythonAttrs (oldAttrs: {
-    propagatedBuildInputs = [ pycrypto ];
-  });
-in
-stdenv.mkDerivation rec {
-  pname = "weechat-otr";
-  version = "1.9.2";
-
-  src = fetchFromGitHub {
-    repo = "weechat-otr";
-    owner = "mmb";
-    rev = "v${version}";
-    hash = "sha256-QpeJwkMU6t3kK0QgnobvEvnSCGVIGPHR3AMh41Haz9I=";
-  };
-
-  patches = [
-    (replaceVars ./libpath.patch {
-      env = "${
-        buildEnv {
-          name = "weechat-otr-env";
-          paths = [
-            potr
-            pycrypto
-          ];
-        }
-      }/${python3Packages.python.sitePackages}";
-    })
-  ];
-
-  passthru.scripts = [ "weechat_otr.py" ];
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp weechat_otr.py $out/share/weechat_otr.py
-  '';
-
-  meta = {
-    homepage = "https://github.com/mmb/weechat-otr";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    description = "WeeChat script for Off-the-Record messaging";
-    knownVulnerabilities = [
-      "There is no upstream release since 2018-03."
-      "Utilizes deprecated and vulnerable pycrypto library with Debian patches from 2020-04."
-    ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/libpath.patch b/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/libpath.patch
deleted file mode 100644
index a7b77ed9b602..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/libpath.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/weechat_otr.py b/weechat_otr.py
-index 0ccfb35..c42bebf 100644
---- a/weechat_otr.py
-+++ b/weechat_otr.py
-@@ -41,6 +41,8 @@ import shlex
- import shutil
- import sys
- 
-+sys.path.append('@env@')
-+
- import potr
- import weechat
- 
diff --git a/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix b/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix
deleted file mode 100644
index 828030fa69e5..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation {
-  pname = "weechat-zncplayback";
-  version = "0.2.1";
-
-  src = fetchurl {
-    url = "https://github.com/weechat/scripts/raw/bcc9643136addd2cd68ac957dd64e336e4f88aa1/python/zncplayback.py";
-    hash = "sha256-w5/PK4gncVm5ymOPrxI96vdg6v6I3EiMeYC8rqy5Ysw=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp $src $out/share/zncplayback.py
-  '';
-
-  passthru = {
-    scripts = [ "zncplayback.py" ];
-  };
-
-  meta = {
-    description = "Add support for the ZNC Playback module";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ qyliss ];
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/wrapper.nix b/pkgs/applications/networking/irc/weechat/wrapper.nix
deleted file mode 100644
index 7202810132cf..000000000000
--- a/pkgs/applications/networking/irc/weechat/wrapper.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{
-  lib,
-  runCommand,
-  writeScriptBin,
-  buildEnv,
-  python3Packages,
-  perlPackages,
-  runtimeShell,
-}:
-
-weechat:
-
-let
-  wrapper =
-    {
-      installManPages ? true,
-      configure ?
-        { availablePlugins, ... }:
-        {
-          # Do not include PHP by default, because it bloats the closure, doesn't
-          # build on Darwin, and there are no official PHP scripts.
-          plugins = builtins.attrValues (removeAttrs availablePlugins [ "php" ]);
-        },
-    }:
-
-    let
-      perlInterpreter = perlPackages.perl;
-      availablePlugins =
-        let
-          simplePlugin = name: { pluginFile = "${weechat.${name}}/lib/weechat/plugins/${name}.so"; };
-        in
-        rec {
-          python = (simplePlugin "python") // {
-            extraEnv = ''
-              export PATH="${python3Packages.python}/bin:$PATH"
-            '';
-            withPackages =
-              pkgsFun:
-              (
-                python
-                // {
-                  extraEnv = ''
-                    ${python.extraEnv}
-                    export PYTHONHOME="${python3Packages.python.withPackages pkgsFun}"
-                  '';
-                }
-              );
-          };
-          perl = (simplePlugin "perl") // {
-            extraEnv = ''
-              export PATH="${perlInterpreter}/bin:$PATH"
-            '';
-            withPackages =
-              pkgsFun:
-              (
-                perl
-                // {
-                  extraEnv = ''
-                    ${perl.extraEnv}
-                    export PERL5LIB=${perlPackages.makeFullPerlPath (pkgsFun perlPackages)}
-                  '';
-                }
-              );
-          };
-          tcl = simplePlugin "tcl";
-          ruby = simplePlugin "ruby";
-          guile = simplePlugin "guile";
-          lua = simplePlugin "lua";
-          php = simplePlugin "php";
-        };
-
-      config = configure { inherit availablePlugins; };
-
-      plugins = config.plugins or (builtins.attrValues availablePlugins);
-
-      pluginsDir = runCommand "weechat-plugins" { } ''
-        mkdir -p $out/plugins
-        for plugin in ${lib.concatMapStringsSep " " (p: p.pluginFile) plugins} ; do
-          ln -s $plugin $out/plugins
-        done
-      '';
-
-      init =
-        let
-          init = builtins.replaceStrings [ "\n" ] [ ";" ] (config.init or "");
-
-          mkScript = drv: lib.forEach drv.scripts (script: "/script load ${drv}/share/${script}");
-
-          scripts = builtins.concatStringsSep ";" (
-            lib.foldl (scripts: drv: scripts ++ mkScript drv) [ ] (config.scripts or [ ])
-          );
-        in
-        "${scripts};${init}";
-
-      mkWeechat =
-        bin:
-        (writeScriptBin bin ''
-          #!${runtimeShell}
-          export WEECHAT_EXTRA_LIBDIR=${pluginsDir}
-          ${lib.concatMapStringsSep "\n" (p: lib.optionalString (p ? extraEnv) p.extraEnv) plugins}
-          exec ${weechat}/bin/${bin} "$@" --run-command ${lib.escapeShellArg init}
-        '')
-        // {
-          inherit (weechat) name man;
-          unwrapped = weechat;
-          outputs = [
-            "out"
-            "man"
-          ];
-        };
-    in
-    buildEnv {
-      pname = "weechat-bin-env";
-      inherit (weechat) version;
-      extraOutputsToInstall = lib.optionals installManPages [ "man" ];
-      paths = [
-        (mkWeechat "weechat")
-        (mkWeechat "weechat-headless")
-        (runCommand "weechat-out-except-bin" { } ''
-          mkdir $out
-          ln -sf ${weechat}/include $out/include
-          ln -sf ${weechat}/lib $out/lib
-          ln -sf ${weechat}/share $out/share
-        '')
-      ];
-      meta = removeAttrs weechat.meta [ "outputsToInstall" ];
-    };
-
-in
-lib.makeOverridable wrapper
diff --git a/pkgs/by-name/we/weechat-unwrapped/package.nix b/pkgs/by-name/we/weechat-unwrapped/package.nix
new file mode 100644
index 000000000000..1875511c6340
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/package.nix
@@ -0,0 +1,213 @@
+{
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  lib,
+  ncurses,
+  openssl,
+  cjson,
+  enchant,
+  gnutls,
+  gettext,
+  zlib,
+  curl,
+  pkg-config,
+  libgcrypt,
+  cmake,
+  darwin,
+  libiconv,
+  asciidoctor, # manpages
+  enableTests ? !stdenv.hostPlatform.isDarwin,
+  cpputest,
+  guileSupport ? true,
+  guile_3_0,
+  luaSupport ? true,
+  lua5_3,
+  perlSupport ? true,
+  perl,
+  pythonSupport ? true,
+  python3Packages,
+  rubySupport ? true,
+  ruby,
+  tclSupport ? true,
+  tcl,
+  phpSupport ? !stdenv.hostPlatform.isDarwin,
+  php,
+  systemdLibs,
+  libxml2,
+  pcre2,
+  libargon2,
+  extraBuildInputs ? [ ],
+  writeScript,
+  versionCheckHook,
+}:
+
+let
+  inherit (darwin) libresolv;
+  guile = guile_3_0;
+  inherit (python3Packages) python;
+  php-embed = php.override {
+    embedSupport = true;
+    apxs2Support = false;
+  };
+  plugins = [
+    {
+      name = "perl";
+      enabled = perlSupport;
+      cmakeFlag = "ENABLE_PERL";
+      buildInputs = [ perl ];
+    }
+    {
+      name = "tcl";
+      enabled = tclSupport;
+      cmakeFlag = "ENABLE_TCL";
+      buildInputs = [ tcl ];
+    }
+    {
+      name = "ruby";
+      enabled = rubySupport;
+      cmakeFlag = "ENABLE_RUBY";
+      buildInputs = [ ruby ];
+    }
+    {
+      name = "guile";
+      enabled = guileSupport;
+      cmakeFlag = "ENABLE_GUILE";
+      buildInputs = [ guile ];
+    }
+    {
+      name = "lua";
+      enabled = luaSupport;
+      cmakeFlag = "ENABLE_LUA";
+      buildInputs = [ lua5_3 ];
+    }
+    {
+      name = "python";
+      enabled = pythonSupport;
+      cmakeFlag = "ENABLE_PYTHON3";
+      buildInputs = [ python ];
+    }
+    {
+      name = "php";
+      enabled = phpSupport;
+      cmakeFlag = "ENABLE_PHP";
+      buildInputs = [
+        php-embed.unwrapped.dev
+        libxml2
+        pcre2
+        libargon2
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
+    }
+  ];
+  enabledPlugins = builtins.filter (p: p.enabled) plugins;
+
+in
+
+assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
+
+stdenv.mkDerivation rec {
+  pname = "weechat";
+  version = "4.10.6";
+
+  src = fetchurl {
+    url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
+    hash = "sha256-kUJjeS5mklLgwL4PTWcaGCk078K+SrcVduWtdTy8Sgk=";
+  };
+
+  patches = [
+    # https://github.com/weechat/weechat/issues/2031
+    (fetchpatch {
+      url = "https://github.com/weechat/weechat/commit/b457688b41e429372a3dac64efd2534fdf4b2f73.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-3UBsAsAVWDnaQ9RSxJkg8+MYTXyoM4l46b56BW7wzuY=";
+    })
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ]
+  ++ map (p: p.name) enabledPlugins;
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_MAN" true)
+    (lib.cmakeBool "ENABLE_DOC" true)
+    (lib.cmakeBool "ENABLE_DOC_INCOMPLETE" true)
+    (lib.cmakeBool "ENABLE_TESTS" enableTests)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "ICONV_LIBRARY" "${libiconv}/lib/libiconv.dylib")
+  ]
+  ++ map (p: lib.cmakeBool p.cmakeFlag p.enabled) plugins;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    asciidoctor
+  ]
+  ++ lib.optionals enableTests [ cpputest ];
+
+  buildInputs = [
+    ncurses
+    openssl
+    cjson
+    enchant
+    gnutls
+    gettext
+    zlib
+    curl
+    libgcrypt
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libresolv
+  ]
+  ++ lib.concatMap (p: p.buildInputs) enabledPlugins
+  ++ extraBuildInputs;
+
+  env.NIX_CFLAGS_COMPILE =
+    "-I${python}/include/${python.libPrefix}"
+    # Fix '_res_9_init: undefined symbol' error
+    + (lib.optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT=1 -lresolv");
+
+  postInstall = ''
+    for p in ${lib.concatMapStringsSep " " (p: p.name) enabledPlugins}; do
+      from=$out/lib/weechat/plugins/$p.so
+      to=''${!p}/lib/weechat/plugins/$p.so
+      mkdir -p $(dirname $to)
+      mv $from $to
+    done
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = writeScript "update-weechat" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p coreutils gawk git gnugrep common-updater-scripts
+    set -eu -o pipefail
+
+    version="$(git ls-remote --refs https://github.com/weechat/weechat | \
+      awk '{ print $2 }' | \
+      grep "refs/tags/v" | \
+      sed -E -e 's,refs/tags/v(.*)$,\1,' | \
+      sort --version-sort --reverse | \
+      head -n1)"
+    update-source-version weechat-unwrapped "$version"
+  '';
+
+  meta = {
+    homepage = "https://weechat.org/";
+    changelog = "https://github.com/weechat/weechat/releases/tag/v${version}";
+    description = "Fast, light and extensible chat client";
+    longDescription = ''
+      You can find more documentation as to how to customize this package
+      (e.g. adding python modules for scripts that would require them, etc.)
+      on https://nixos.org/nixpkgs/manual/#sec-weechat .
+    '';
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ abbe ];
+    mainProgram = "weechat";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/autosort/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/autosort/default.nix
new file mode 100644
index 000000000000..38773bfb9cb8
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/autosort/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  weechat,
+}:
+
+stdenv.mkDerivation {
+  pname = "weechat-autosort";
+  version = "3.10";
+
+  src = fetchurl {
+    url = "https://github.com/weechat/scripts/raw/13aef991ca879fc0ff116874a45b09bc2db10607/python/autosort.py";
+    hash = "sha256-xuZUssjGd0l7lCx96d0V8LL+0O3zIxYlWMoDsdzwMf4=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp $src $out/share/autosort.py
+  '';
+
+  passthru = {
+    scripts = [ "autosort.py" ];
+  };
+
+  meta = {
+    inherit (weechat.meta) platforms;
+    description = "autosort automatically keeps your buffers sorted and grouped by server";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/buffer_autoset/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/buffer_autoset/default.nix
new file mode 100644
index 000000000000..e7c4a0adce79
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/buffer_autoset/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  weechat,
+}:
+
+stdenv.mkDerivation {
+  pname = "buffer_autoset";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/weechat/scripts/2b308b44df39ba6563d02b2bcd40c384ec2777dc/python/buffer_autoset.py";
+    hash = "sha256-IdIe3/ndXX3LKt1JoYhQIdlNDxl9KW5kwKvJeJ0eVDM=";
+  };
+
+  dontUnpack = true;
+
+  passthru.scripts = [ "buffer_autoset.py" ];
+
+  installPhase = ''
+    install -D $src $out/share/buffer_autoset.py
+  '';
+
+  meta = {
+    inherit (weechat.meta) platforms;
+    description = "WeeChat script which auto-set buffer properties when a buffer is opened";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ govanify ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/colorize_nicks/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/colorize_nicks/default.nix
new file mode 100644
index 000000000000..e3553316649d
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/colorize_nicks/default.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  weechat,
+}:
+
+stdenv.mkDerivation {
+  pname = "weechat-colorize_nicks";
+  version = "27";
+
+  src = fetchurl {
+    url = "https://github.com/weechat/scripts/raw/bc8a9051800779a036ba11689a277cd5f03657b2/python/colorize_nicks.py";
+    hash = "sha256-umuxcwoTm60vqrVC3h3V+qwbQaUOKoOjDCf4vRHyKkI=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp $src $out/share/colorize_nicks.py
+  '';
+
+  passthru = {
+    scripts = [ "colorize_nicks.py" ];
+  };
+
+  meta = {
+    inherit (weechat.meta) platforms;
+    description = "Use the weechat nick colors in the chat area";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qyliss ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/default.nix
new file mode 100644
index 000000000000..251c662ad51f
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/default.nix
@@ -0,0 +1,39 @@
+{
+  callPackage,
+  perlPackages,
+  python3Packages,
+}:
+
+{
+  autosort = callPackage ./autosort { };
+
+  colorize_nicks = callPackage ./colorize_nicks { };
+
+  edit = callPackage ./edit { };
+
+  multiline = callPackage ./multiline {
+    inherit (perlPackages) PodParser;
+  };
+
+  url_hint = callPackage ./url_hint { };
+
+  weechat-grep = callPackage ./weechat-grep { };
+
+  weechat-matrix = python3Packages.callPackage ./weechat-matrix { };
+
+  weechat-notify-send = python3Packages.callPackage ./weechat-notify-send { };
+
+  wee-slack = callPackage ./wee-slack { };
+
+  weechat-autosort = callPackage ./weechat-autosort { };
+
+  weechat-otr = callPackage ./weechat-otr { };
+
+  weechat-go = callPackage ./weechat-go { };
+
+  buffer_autoset = callPackage ./buffer_autoset { };
+
+  highmon = callPackage ./highmon { };
+
+  zncplayback = callPackage ./zncplayback { };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/edit/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/edit/default.nix
new file mode 100644
index 000000000000..dbdd7c8152c7
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/edit/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  weechat,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "edit-weechat";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "keith";
+    repo = "edit-weechat";
+    rev = version;
+    hash = "sha256-3Bgd0ueiQYfhGHyUxwyNIalGN6lsCLayuRTODijIgug=";
+  };
+
+  dontBuild = true;
+
+  passthru.scripts = [ "edit.py" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D edit.py $out/share/edit.py
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (weechat.meta) platforms;
+    description = "This simple weechat plugin allows you to compose messages in your $EDITOR";
+    homepage = "https://github.com/keith/edit-weechat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eraserhd ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/highmon/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/highmon/default.nix
new file mode 100644
index 000000000000..4d5b75234b5a
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/highmon/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  weechat,
+}:
+
+stdenv.mkDerivation {
+  pname = "highmon";
+  version = "2.7";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/KenjiE20/highmon/182e67d070c75efc81999e68c2ac7fdfe44d2872/highmon.pl";
+    hash = "sha256-OfKhEmZJ31Cooh5bsLS8m6shTXekJGzFZYOKsJj+b+8=";
+  };
+
+  dontUnpack = true;
+
+  passthru.scripts = [ "highmon.pl" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D $src $out/share/highmon.pl
+
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (weechat.meta) platforms;
+    homepage = "https://github.com/KenjiE20/highmon/";
+    description = "WeeChat script that adds 'Highlight Monitor'";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ govanify ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/multiline/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/multiline/default.nix
new file mode 100644
index 000000000000..6e50b3a3bace
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/multiline/default.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  replaceVars,
+  PodParser,
+}:
+
+stdenv.mkDerivation {
+  pname = "multiline";
+  version = "0.6.4";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/weechat/scripts/5f073d966e98d54344a91be4f5afc0ec9e2697dc/perl/multiline.pl";
+    hash = "sha256-TXbU2Q7Tm8iTwOQqrWpqHXuKrjoBFLyUWRsH+TsR9Lo=";
+  };
+
+  dontUnpack = true;
+  prePatch = ''
+    cp $src multiline.pl
+  '';
+
+  patches = [
+    # The script requires a special Perl environment.
+    (replaceVars ./libpath.patch {
+      env = PodParser;
+    })
+  ];
+
+  passthru.scripts = [ "multiline.pl" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D multiline.pl $out/share/multiline.pl
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Multi-line edit box";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/multiline/libpath.patch b/pkgs/by-name/we/weechat-unwrapped/scripts/multiline/libpath.patch
new file mode 100644
index 000000000000..34299f20d8c2
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/multiline/libpath.patch
@@ -0,0 +1,9 @@
+diff --git a/multiline.pl b/multiline.pl
+index 54474d4..42fbef8 100644
+--- a/multiline.pl
++++ b/multiline.pl
+@@ -1,3 +1,4 @@
++use lib '@env@/lib/perl5/site_perl';
+ use strict; use warnings;
+ $INC{'Encode/ConfigLocal.pm'}=1;
+ require Encode;
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/url_hint/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/url_hint/default.nix
new file mode 100644
index 000000000000..832b3378cc6a
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/url_hint/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  weechat,
+}:
+
+stdenv.mkDerivation {
+  pname = "url_hint";
+  version = "0.8";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/weechat/scripts/10671d785ea3f9619d0afd0d7a1158bfa4ee3938/python/url_hint.py";
+    hash = "sha256-Ws9BJvs6kEO4yF0MMQb6C7SBqKGu0dkWBhB7cvBMhSs=";
+  };
+
+  dontUnpack = true;
+
+  passthru.scripts = [ "url_hint.py" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D $src $out/share/url_hint.py
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (weechat.meta) platforms;
+    description = "WeeChat URL opening script";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eraserhd ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/default.nix
new file mode 100644
index 000000000000..907be0dd6962
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  replaceVars,
+  buildEnv,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+stdenv.mkDerivation {
+  pname = "wee-slack";
+  version = "2.11.0-unstable-2026-01-07";
+
+  src = fetchFromGitHub {
+    repo = "wee-slack";
+    owner = "wee-slack";
+    rev = "08a9cd05d482772e79d879e0b99ddd66a94d979d";
+    hash = "sha256-9S8XI+ZSzXcWOQbH6hxZ3N8VEczRE0+xxh5w9dqTL00=";
+  };
+
+  patches = [
+    (replaceVars ./libpath.patch {
+      env = "${
+        buildEnv {
+          name = "wee-slack-env";
+          paths = with python3Packages; [
+            websocket-client
+          ];
+        }
+      }/${python3Packages.python.sitePackages}";
+    })
+    ./load_weemoji_path.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace wee_slack.py --subst-var out
+  '';
+
+  passthru.scripts = [ "wee_slack.py" ];
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp wee_slack.py $out/share/wee_slack.py
+    install -D -m 0444 weemoji.json $out/share/wee-slack/weemoji.json
+  '';
+
+  meta = {
+    homepage = "https://github.com/wee-slack/wee-slack";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    description = ''
+      A WeeChat plugin for Slack.com. Synchronizes read markers, provides typing notification, search, etc..
+    '';
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/libpath.patch b/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/libpath.patch
new file mode 100644
index 000000000000..a6e38c16fb14
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/libpath.patch
@@ -0,0 +1,13 @@
+diff --git a/wee_slack.py b/wee_slack.py
+index e4716b4..f673b7c 100644
+--- a/wee_slack.py
++++ b/wee_slack.py
+@@ -31,6 +31,8 @@ import string
+ # See https://github.com/numpy/numpy/issues/11925
+ sys.modules["numpy"] = None
+ 
++sys.path.append('@env@')
++
+ from websocket import (  # noqa: E402
+     ABNF,
+     create_connection,
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/load_weemoji_path.patch b/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/load_weemoji_path.patch
new file mode 100644
index 000000000000..1e97dc32fa65
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/wee-slack/load_weemoji_path.patch
@@ -0,0 +1,25 @@
+diff --git a/wee_slack.py b/wee_slack.py
+index e4716b4..ffd122d 100644
+--- a/wee_slack.py
++++ b/wee_slack.py
+@@ -6092,19 +6092,7 @@ def create_slack_debug_buffer():
+ 
+ def load_emoji():
+     try:
+-        weechat_dir = w.info_get("weechat_data_dir", "") or w.info_get(
+-            "weechat_dir", ""
+-        )
+-        weechat_sharedir = w.info_get("weechat_sharedir", "")
+-        local_weemoji, global_weemoji = (
+-            "{}/weemoji.json".format(path) for path in (weechat_dir, weechat_sharedir)
+-        )
+-        path = (
+-            global_weemoji
+-            if os.path.exists(global_weemoji) and not os.path.exists(local_weemoji)
+-            else local_weemoji
+-        )
+-        with open(path, "r") as ef:
++        with open("@out@/share/wee-slack/weemoji.json", "r") as ef:
+             emojis = json.loads(ef.read())
+             if "emoji" in emojis:
+                 print_error(
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-autosort/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-autosort/default.nix
new file mode 100644
index 000000000000..509d8149f252
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-autosort/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "weechat-autosort";
+  version = "3.9";
+
+  src = fetchFromGitHub {
+    owner = "de-vri-es";
+    repo = "weechat-autosort";
+    rev = "d62fa8633015ebc2676060fcdae88c402977be46";
+    hash = "sha256-doYDRIWiuHam2i3r3J3BZuWEhopoN4jms/xPXGyypok=";
+  };
+
+  passthru.scripts = [ "autosort.py" ];
+  installPhase = ''
+    install -D autosort.py $out/share/autosort.py
+  '';
+
+  meta = {
+    description = "Autosort is a weechat script to automatically or manually keep your buffers sorted";
+    homepage = "https://github.com/de-vri-es/weechat-autosort";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-go/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-go/default.nix
new file mode 100644
index 000000000000..681264e4c829
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-go/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  weechat,
+}:
+
+stdenv.mkDerivation {
+  pname = "weechat-go";
+  version = "2.7";
+
+  src = fetchurl {
+    url = "https://github.com/weechat/scripts/raw/414cff3ee605ba204b607742430a21443c035b08/python/go.py";
+    hash = "sha256-lbMy+yru5od+NRV4sCYlhCImVeEqwBkX/548HOR1yy4=";
+  };
+
+  dontUnpack = true;
+
+  passthru.scripts = [ "go.py" ];
+
+  installPhase = ''
+    install -D $src $out/share/go.py
+  '';
+
+  meta = {
+    inherit (weechat.meta) platforms;
+    description = "WeeChat script to quickly jump to different buffers";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ govanify ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-grep/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-grep/default.nix
new file mode 100644
index 000000000000..d8993c72a205
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-grep/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "weechat-grep";
+  version = "0.8.6";
+
+  src = fetchurl {
+    url = "https://github.com/weechat/scripts/raw/1e3caac903e0d7873ca76ae7d2451ba5493661de/python/grep.py";
+    hash = "sha256-qxa3HxvoLhGffnfXVCrvRWE5h9vHsXuegPx6hYJ5WV0=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp $src $out/share/grep.py
+  '';
+
+  passthru = {
+    scripts = [ "grep.py" ];
+  };
+
+  meta = {
+    description = "Search in Weechat buffers and logs (for Weechat 0.3.*)";
+    homepage = "https://github.com/weechat/scripts/blob/master/python/grep.py";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-matrix/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-matrix/default.nix
new file mode 100644
index 000000000000..24c15c5fbe69
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-matrix/default.nix
@@ -0,0 +1,108 @@
+{
+  buildPythonPackage,
+  lib,
+  python,
+  fetchFromGitHub,
+  fetchpatch,
+  pyopenssl,
+  webcolors,
+  future,
+  atomicwrites,
+  attrs,
+  logbook,
+  pygments,
+  matrix-nio,
+  aiohttp,
+  requests,
+}:
+
+let
+  scriptPython = python.withPackages (
+    ps: with ps; [
+      aiohttp
+      requests
+      python-magic
+    ]
+  );
+
+  version = "0.3.0";
+in
+buildPythonPackage {
+  pname = "weechat-matrix";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "poljar";
+    repo = "weechat-matrix";
+    rev = version;
+    hash = "sha256-o4kgneszVLENG167nWnk2FxM+PsMzi+PSyMUMIktZcc=";
+  };
+
+  patches = [
+    # server: remove set_npn_protocols()
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/poljar/weechat-matrix/pull/309.patch";
+      hash = "sha256-Grdht+TOFvCYRpL7uhPivqL7YzLoNVF3iQNHgbv1Te0=";
+    })
+    # Fix compatibility with matrix-nio 0.21
+    (fetchpatch {
+      url = "https://github.com/poljar/weechat-matrix/commit/feae9fda26ea9de98da9cd6733980a203115537e.patch";
+      hash = "sha256-MAfxJ85dqz5PNwp/GJdHA2VvXVdWh+Ayx5g0oHiw9rs=";
+      includes = [ "matrix/config.py" ];
+    })
+  ];
+
+  propagatedBuildInputs = [
+    pyopenssl
+    webcolors
+    future
+    atomicwrites
+    attrs
+    logbook
+    pygments
+    (matrix-nio.override { withVodozemac = true; })
+    aiohttp
+    requests
+  ];
+
+  passthru.scripts = [ "matrix.py" ];
+
+  dontBuild = true;
+  doCheck = false;
+
+  pyproject = false;
+
+  installPhase = ''
+    mkdir -p $out/share $out/bin
+    cp main.py $out/share/matrix.py
+
+    cp contrib/matrix_upload.py $out/bin/matrix_upload
+    cp contrib/matrix_decrypt.py $out/bin/matrix_decrypt
+    cp contrib/matrix_sso_helper.py $out/bin/matrix_sso_helper
+    substituteInPlace $out/bin/matrix_upload \
+      --replace-fail '/usr/bin/env -S python3' '${scriptPython}/bin/python'
+    substituteInPlace $out/bin/matrix_sso_helper \
+      --replace-fail '/usr/bin/env -S python3' '${scriptPython}/bin/python'
+    substituteInPlace $out/bin/matrix_decrypt \
+      --replace-fail '/usr/bin/env python3' '${scriptPython}/bin/python'
+
+    mkdir -p $out/${python.sitePackages}
+    cp -r matrix $out/${python.sitePackages}/matrix
+  '';
+
+  dontPatchShebangs = true;
+  postFixup = ''
+    addToSearchPath program_PYTHONPATH $out/${python.sitePackages}
+    patchPythonScript $out/share/matrix.py
+    substituteInPlace $out/${python.sitePackages}/matrix/server.py --replace-fail \"matrix_sso_helper\" \"$out/bin/matrix_sso_helper\"
+    substituteInPlace $out/${python.sitePackages}/matrix/uploads.py --replace-fail \"matrix_upload\" \"$out/bin/matrix_upload\"
+  '';
+
+  meta = {
+    description = "Python plugin for Weechat that lets Weechat communicate over the Matrix protocol";
+    homepage = "https://github.com/poljar/weechat-matrix";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ tilpner ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-notify-send/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-notify-send/default.nix
new file mode 100644
index 000000000000..6c6c69ab3ac1
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-notify-send/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libnotify,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "weechat-notify-send";
+  version = "0.10";
+
+  src = fetchFromGitHub {
+    owner = "s3rvac";
+    repo = "weechat-notify-send";
+    rev = "v${version}";
+    hash = "sha256-7uw0IdRSxhPrLqdgECKB9eOrtFj+2HTILBhakKiRuNQ=";
+  };
+
+  passthru.scripts = [ "notify_send.py" ];
+
+  dontBuild = true;
+  doCheck = false;
+
+  installPhase = ''
+    install -D notify_send.py $out/share/notify_send.py
+    substituteInPlace $out/share/notify_send.py \
+      --replace "'notify-send'" "'${libnotify}/bin/notify-send'"
+  '';
+
+  meta = {
+    description = "WeeChat script that sends highlight and message notifications through notify-send";
+    homepage = "https://github.com/s3rvac/weechat-notify-send";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tobim ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-otr/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-otr/default.nix
new file mode 100644
index 000000000000..ba55ce5f32fb
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-otr/default.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  replaceVars,
+  buildEnv,
+  fetchgit,
+  fetchFromGitHub,
+  python3Packages,
+  gmp,
+}:
+
+let
+  # pure-python-otr (potr) requires an older version of pycrypto, which is
+  # not compatible with pycryptodome. Therefore, the latest patched version
+  # of pycrypto will be fetched from the Debian project.
+  # https://security-tracker.debian.org/tracker/source-package/python-crypto
+
+  pycrypto = python3Packages.buildPythonPackage rec {
+    pname = "pycrypto";
+    version = "2.6.1-13.1";
+    format = "setuptools";
+
+    src = fetchgit {
+      url = "https://salsa.debian.org/sramacher/python-crypto.git";
+      rev = "debian/${version}";
+      hash = "sha256-ThQ9LgYvuWhxNmtO1Z461TE9j/pwOlhsBvPR+GjFUNU=";
+    };
+
+    postPatch = ''
+      for p in debian/patches/*.patch; do
+        patch -p1 < "$p"
+      done
+    '';
+
+    buildInputs = [ gmp ];
+
+    # Tests are relying on old Python 2 modules.
+    doCheck = false;
+
+    preConfigure = ''
+      sed -i 's,/usr/include,/no-such-dir,' configure
+      sed -i "s!,'/usr/include/'!!" setup.py
+    '';
+  };
+
+  potr = python3Packages.potr.overridePythonAttrs (oldAttrs: {
+    propagatedBuildInputs = [ pycrypto ];
+  });
+in
+stdenv.mkDerivation rec {
+  pname = "weechat-otr";
+  version = "1.9.2";
+
+  src = fetchFromGitHub {
+    repo = "weechat-otr";
+    owner = "mmb";
+    rev = "v${version}";
+    hash = "sha256-QpeJwkMU6t3kK0QgnobvEvnSCGVIGPHR3AMh41Haz9I=";
+  };
+
+  patches = [
+    (replaceVars ./libpath.patch {
+      env = "${
+        buildEnv {
+          name = "weechat-otr-env";
+          paths = [
+            potr
+            pycrypto
+          ];
+        }
+      }/${python3Packages.python.sitePackages}";
+    })
+  ];
+
+  passthru.scripts = [ "weechat_otr.py" ];
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp weechat_otr.py $out/share/weechat_otr.py
+  '';
+
+  meta = {
+    homepage = "https://github.com/mmb/weechat-otr";
+    license = lib.licenses.gpl3;
+    maintainers = [ ];
+    description = "WeeChat script for Off-the-Record messaging";
+    knownVulnerabilities = [
+      "There is no upstream release since 2018-03."
+      "Utilizes deprecated and vulnerable pycrypto library with Debian patches from 2020-04."
+    ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-otr/libpath.patch b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-otr/libpath.patch
new file mode 100644
index 000000000000..a7b77ed9b602
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/weechat-otr/libpath.patch
@@ -0,0 +1,13 @@
+diff --git a/weechat_otr.py b/weechat_otr.py
+index 0ccfb35..c42bebf 100644
+--- a/weechat_otr.py
++++ b/weechat_otr.py
+@@ -41,6 +41,8 @@ import shlex
+ import shutil
+ import sys
+ 
++sys.path.append('@env@')
++
+ import potr
+ import weechat
+ 
diff --git a/pkgs/by-name/we/weechat-unwrapped/scripts/zncplayback/default.nix b/pkgs/by-name/we/weechat-unwrapped/scripts/zncplayback/default.nix
new file mode 100644
index 000000000000..828030fa69e5
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/scripts/zncplayback/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "weechat-zncplayback";
+  version = "0.2.1";
+
+  src = fetchurl {
+    url = "https://github.com/weechat/scripts/raw/bcc9643136addd2cd68ac957dd64e336e4f88aa1/python/zncplayback.py";
+    hash = "sha256-w5/PK4gncVm5ymOPrxI96vdg6v6I3EiMeYC8rqy5Ysw=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp $src $out/share/zncplayback.py
+  '';
+
+  passthru = {
+    scripts = [ "zncplayback.py" ];
+  };
+
+  meta = {
+    description = "Add support for the ZNC Playback module";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qyliss ];
+  };
+}
diff --git a/pkgs/by-name/we/weechat-unwrapped/wrapper.nix b/pkgs/by-name/we/weechat-unwrapped/wrapper.nix
new file mode 100644
index 000000000000..7202810132cf
--- /dev/null
+++ b/pkgs/by-name/we/weechat-unwrapped/wrapper.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  runCommand,
+  writeScriptBin,
+  buildEnv,
+  python3Packages,
+  perlPackages,
+  runtimeShell,
+}:
+
+weechat:
+
+let
+  wrapper =
+    {
+      installManPages ? true,
+      configure ?
+        { availablePlugins, ... }:
+        {
+          # Do not include PHP by default, because it bloats the closure, doesn't
+          # build on Darwin, and there are no official PHP scripts.
+          plugins = builtins.attrValues (removeAttrs availablePlugins [ "php" ]);
+        },
+    }:
+
+    let
+      perlInterpreter = perlPackages.perl;
+      availablePlugins =
+        let
+          simplePlugin = name: { pluginFile = "${weechat.${name}}/lib/weechat/plugins/${name}.so"; };
+        in
+        rec {
+          python = (simplePlugin "python") // {
+            extraEnv = ''
+              export PATH="${python3Packages.python}/bin:$PATH"
+            '';
+            withPackages =
+              pkgsFun:
+              (
+                python
+                // {
+                  extraEnv = ''
+                    ${python.extraEnv}
+                    export PYTHONHOME="${python3Packages.python.withPackages pkgsFun}"
+                  '';
+                }
+              );
+          };
+          perl = (simplePlugin "perl") // {
+            extraEnv = ''
+              export PATH="${perlInterpreter}/bin:$PATH"
+            '';
+            withPackages =
+              pkgsFun:
+              (
+                perl
+                // {
+                  extraEnv = ''
+                    ${perl.extraEnv}
+                    export PERL5LIB=${perlPackages.makeFullPerlPath (pkgsFun perlPackages)}
+                  '';
+                }
+              );
+          };
+          tcl = simplePlugin "tcl";
+          ruby = simplePlugin "ruby";
+          guile = simplePlugin "guile";
+          lua = simplePlugin "lua";
+          php = simplePlugin "php";
+        };
+
+      config = configure { inherit availablePlugins; };
+
+      plugins = config.plugins or (builtins.attrValues availablePlugins);
+
+      pluginsDir = runCommand "weechat-plugins" { } ''
+        mkdir -p $out/plugins
+        for plugin in ${lib.concatMapStringsSep " " (p: p.pluginFile) plugins} ; do
+          ln -s $plugin $out/plugins
+        done
+      '';
+
+      init =
+        let
+          init = builtins.replaceStrings [ "\n" ] [ ";" ] (config.init or "");
+
+          mkScript = drv: lib.forEach drv.scripts (script: "/script load ${drv}/share/${script}");
+
+          scripts = builtins.concatStringsSep ";" (
+            lib.foldl (scripts: drv: scripts ++ mkScript drv) [ ] (config.scripts or [ ])
+          );
+        in
+        "${scripts};${init}";
+
+      mkWeechat =
+        bin:
+        (writeScriptBin bin ''
+          #!${runtimeShell}
+          export WEECHAT_EXTRA_LIBDIR=${pluginsDir}
+          ${lib.concatMapStringsSep "\n" (p: lib.optionalString (p ? extraEnv) p.extraEnv) plugins}
+          exec ${weechat}/bin/${bin} "$@" --run-command ${lib.escapeShellArg init}
+        '')
+        // {
+          inherit (weechat) name man;
+          unwrapped = weechat;
+          outputs = [
+            "out"
+            "man"
+          ];
+        };
+    in
+    buildEnv {
+      pname = "weechat-bin-env";
+      inherit (weechat) version;
+      extraOutputsToInstall = lib.optionals installManPages [ "man" ];
+      paths = [
+        (mkWeechat "weechat")
+        (mkWeechat "weechat-headless")
+        (runCommand "weechat-out-except-bin" { } ''
+          mkdir $out
+          ln -sf ${weechat}/include $out/include
+          ln -sf ${weechat}/lib $out/lib
+          ln -sf ${weechat}/share $out/share
+        '')
+      ];
+      meta = removeAttrs weechat.meta [ "outputsToInstall" ];
+    };
+
+in
+lib.makeOverridable wrapper
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4b35bbf3bcf..a92380c78806 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8599,14 +8599,9 @@ with pkgs;
 
   webssh = with python3Packages; toPythonApplication webssh;
 
-  wrapWeechat = callPackage ../applications/networking/irc/weechat/wrapper.nix { };
+  wrapWeechat = callPackage ../by-name/we/weechat-unwrapped/wrapper.nix { };
 
-  weechat-unwrapped = callPackage ../applications/networking/irc/weechat {
-    inherit (darwin) libresolv;
-    guile = guile_3_0;
-  };
-
-  weechatScripts = recurseIntoAttrs (callPackage ../applications/networking/irc/weechat/scripts { });
+  weechatScripts = recurseIntoAttrs (callPackage ../by-name/we/weechat-unwrapped/scripts { });
 
   westonLite = weston.override {
     demoSupport = false;
