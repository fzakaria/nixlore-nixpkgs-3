From: "Mark Cohen" <m@mpc.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keybase-bin: init at 1.0.27-20170728162822+aa79be55c
Date: Tue, 01 Aug 2017 04:13:09 +0000
Message-ID: <27825.patch.13fa43893e51@nixpkgs.nixlore.dev>
In-Reply-To: <27825@nixpkgs.nixlore.dev>
References: <27825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27825/commits/13fa43893e518926800c5beee35ff7453bc784f3
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unify all keybase components (CLI, GUI, FS) in one package based on
latest releases at prerelease.keybase.io
---
 pkgs/tools/security/keybase-bin/default.nix | 66 +++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/tools/security/keybase-bin/default.nix

diff --git a/pkgs/tools/security/keybase-bin/default.nix b/pkgs/tools/security/keybase-bin/default.nix
new file mode 100644
index 000000000000..d1f0cc598918
--- /dev/null
+++ b/pkgs/tools/security/keybase-bin/default.nix
@@ -0,0 +1,66 @@
+with import <nixpkgs> { };
+
+let
+  libPath = stdenv.lib.makeLibraryPath [
+    alsaLib
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gcc.cc
+    gdk_pixbuf
+    glib
+    gnome2.GConf
+    gtk2
+    nspr
+    nss
+    pango
+    systemd
+    xorg.libX11
+    xorg.libxcb
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXScrnSaver
+    xorg.libXtst
+  ];
+in
+  stdenv.mkDerivation rec {
+    name = "keybase-bin-${version}";
+    # version = "1.0.25-20170714172717.73f9070";
+    version = with builtins; replaceStrings ["+"] ["."] (fromJSON (readFile (fetchurl "http://prerelease.keybase.io.s3.amazonaws.com/update-linux-prod.json"))).version;
+    src = builtins.fetchurl "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version}_amd64.deb";
+    phases = ["unpackPhase" "installPhase" "fixupPhase"];
+    unpackPhase = ''
+      ar xf $src
+      tar xf data.tar.xz
+    '';
+    installPhase = ''
+      mkdir -p $out/{bin,share/keybase}
+
+      substitute usr/bin/run_keybase $out/bin/run_keybase --replace /opt $out/share
+      rm usr/bin/run_keybase
+      chmod +x $out/bin/run_keybase
+
+      mv usr/bin/* $out/bin/
+      mv opt/keybase/* $out/share/keybase/
+    '';
+    postFixup = ''
+      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath "${libPath}:\$ORIGIN" "$out/share/keybase/Keybase"
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = https://www.keybase.io/;
+      description = "The Keybase official GUI.";
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ puffnfresh np ];
+    };
+  }
