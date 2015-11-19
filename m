From: "Ashley Towns" <mail@ashleytowns.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adds telegram binary 0.1.19
Date: Thu, 19 Nov 2015 11:46:00 +0000
Message-ID: <11145.patch.34e8c79dd627@nixpkgs.nixlore.dev>
In-Reply-To: <11145@nixpkgs.nixlore.dev>
References: <11145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11145/commits/34e8c79dd627449933095b3100b87c69c3a74e0d
X-GitHub-Login: aktowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/default.nix   | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/default.nix b/pkgs/applications/networking/instant-messengers/telegram/default.nix
new file mode 100644
index 000000000000..58142a4f34ed
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/default.nix
@@ -0,0 +1,89 @@
+{ stdenv, fetchurl, fetchgit, xorg, glib, qt55, fontconfig, freetype, dbus
+, libxkbcommon, makeWrapper, libredirect, xkeyboard_config, makeDesktopItem }:
+
+stdenv.mkDerivation rec {
+  name = "telegram-${version}";
+
+  version = "0.9.10";
+
+  src = fetchurl {
+    urls = [
+      "https://updates.tdesktop.com/tlinux/tsetup.${version}.tar.xz"
+    ];
+    sha256 = "0lp4piiwxv647bw2fr90qi5ardlhvmr0hyg093wlj429hmv2zah5";
+  };
+
+  icon = fetchurl {
+    urls = [
+      "https://github.com/telegramdesktop/tdesktop/raw/master/Telegram/SourceFiles/art/icon128.png"
+    ];
+    sha256 = "0vag0d6lkmzn4w25wmna8icrajs56rlc8dr9lh4lzbihgip1vqll";
+  };
+
+  buildInputs = [
+    stdenv.glibc
+    stdenv.cc.cc
+    glib
+    qt55.qtbase
+    xorg.libSM
+    xorg.libICE
+    xorg.libXrender
+    xorg.libXrandr
+    xorg.libXcursor
+    xorg.libxcb
+    fontconfig
+    freetype
+    xorg.libXext
+    xorg.libX11
+    dbus
+  ];
+
+  phases = "unpackPhase installPhase";
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp Telegram $out/bin/Telegram
+
+    fullPath=
+    for i in $nativeBuildInputs; do
+      fullPath=$fullPath''${fullPath:+:}$i/lib
+    done
+
+    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "$fullPath:$(cat $NIX_CC/nix-support/orig-cc)/lib64" $out/bin/Telegram \
+        --force-rpath
+
+    wrapProgram $out/bin/Telegram \
+      --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
+      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+      --set NIX_REDIRECTS /usr/share/X11/xkb=${xkeyboard_config}/share/X11/xkb
+
+    # Create the desktop item
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications
+    mkdir -p $out/share/pixmaps/
+    cp ${icon} $out/share/pixmaps/Telegram.png
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "Telegram";
+    exec = "Telegram";
+    icon = "Telegram";
+    type = "Application";
+    comment = "Telegram Instant Messenger";
+    desktopName = "Telegram";
+    genericName = "Instant Messenger";
+    categories = "Application;Network;";
+  };
+
+  meta = {
+    description = ''
+      Telegram is a messaging app with a focus on speed and security,
+      it’s super fast, simple and free.
+    '';
+    homepage = http://telegram.org/faq;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b206ad644c0..4de5d6aadbcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13087,6 +13087,8 @@ let
 
   taskserver = callPackage ../servers/misc/taskserver { };
 
+  telegram = callPackage ../applications/networking/instant-messengers/telegram/default.nix { };
+
   telegram-cli = callPackage ../applications/networking/instant-messengers/telegram-cli/default.nix { };
 
   telepathy_gabble = callPackage ../applications/networking/instant-messengers/telepathy/gabble { };
