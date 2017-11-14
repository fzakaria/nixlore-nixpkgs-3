From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase-bin: init at 1.0.35-20171110170110.68245d46b
Date: Tue, 14 Nov 2017 09:59:38 +0000
Message-ID: <31651.patch.3a2b1a68f250@nixpkgs.nixlore.dev>
In-Reply-To: <31651@nixpkgs.nixlore.dev>
References: <31651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31651/commits/3a2b1a68f250bed553c89456e1bc50e5ae5d0b10
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase-bin/default.nix | 73 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/tools/security/keybase-bin/default.nix

diff --git a/pkgs/tools/security/keybase-bin/default.nix b/pkgs/tools/security/keybase-bin/default.nix
new file mode 100644
index 000000000000..339101cb564f
--- /dev/null
+++ b/pkgs/tools/security/keybase-bin/default.nix
@@ -0,0 +1,73 @@
+{ stdenv, fetchurl, buildFHSUserEnv, writeTextFile, alsaLib, atk, cairo, cups
+, dbus, expat, fontconfig, freetype, gcc, gdk_pixbuf, glib, gnome2, gtk2, nspr
+, nss, pango, systemd, xorg, utillinuxMinimal }:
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
+stdenv.mkDerivation rec {
+  name = "keybase-bin-${version}";
+  version = "1.0.35-20171110170110.68245d46b";
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version}_amd64.deb";
+    sha256 = "1n7p0sf3b4h68x9kp2yasdy0qxw9bihlpl3r19lzp45dlnw5c289";
+  };
+  phases = ["unpackPhase" "installPhase" "fixupPhase"];
+  unpackPhase = ''
+    ar xf $src
+    tar xf data.tar.xz
+  '';
+  installPhase = ''
+    mkdir -p $out/share
+    mv opt/keybase $out/share/
+    mv usr/bin $out/
+    substituteInPlace $out/bin/run_keybase --replace /opt/keybase $out/share/keybase
+  '';
+  postFixup = ''
+    for i in \
+      bin/git-remote-keybase \
+      bin/kbfsfuse \
+      bin/kbnm \
+      bin/keybase \
+      share/keybase/Keybase; do
+        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath "${libPath}:\$ORIGIN" "$out/$i"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://www.keybase.io/;
+    description = "The Keybase official GUI, service, and file-system.";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ np ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6b50dcd00a1..7a46eab73390 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2869,6 +2869,8 @@ with pkgs;
 
   kbfs = callPackage ../tools/security/kbfs { };
 
+  keybase-bin = callPackage ../tools/security/keybase-bin { };
+
   keybase-gui = callPackage ../tools/security/keybase-gui { };
 
   keychain = callPackage ../tools/misc/keychain { };
