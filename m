From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchwork: Init at 3.10.1
Date: Tue, 04 Sep 2018 20:46:38 +0000
Message-ID: <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
In-Reply-To: <46062@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062/commits/f02c38ce30ec618ff4691bf6b2dddf3271f5137a
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scuttlebutt/patchwork/default.nix         | 107 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 109 insertions(+)
 create mode 100644 pkgs/applications/networking/scuttlebutt/patchwork/default.nix

diff --git a/pkgs/applications/networking/scuttlebutt/patchwork/default.nix b/pkgs/applications/networking/scuttlebutt/patchwork/default.nix
new file mode 100644
index 000000000000..ca1a88a04797
--- /dev/null
+++ b/pkgs/applications/networking/scuttlebutt/patchwork/default.nix
@@ -0,0 +1,107 @@
+{ stdenv, lib, fetchurl, glibc, zlib, fuse, cairo, atk,
+  pythonPackages, p7zip, udev, dbus, gtk3, pango,
+  gdk_pixbuf, glib, libX11, libXScrnSaver, libXcomposite, libXcursor,
+  libXdamage, libXext, libXfixes, libXi, libXrandr, libXrender, libXtst,
+  libxcb, gnome2, nss, nspr, alsaLib, cups, fontconfig, expat, makeDesktopItem}:
+
+let
+  rpath = lib.makeLibraryPath [
+    alsaLib
+    atk
+    cairo
+    cups
+    dbus 
+    expat
+    fontconfig
+    fuse
+    gdk_pixbuf
+    glib
+    gtk3
+    gnome2.GConf
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libxcb
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    nspr
+    nss
+    pango
+    stdenv.cc.cc 
+    udev
+    zlib.out
+  ];
+
+in stdenv.mkDerivation rec {
+  name = "Patchwork-${version}";
+  version = "3.10.1";
+
+  src = fetchurl {
+    url = "https://github.com/ssbc/patchwork/releases/download/v${version}/${name}-linux-x86_64.AppImage";
+    sha256 = "18dvzh2bfmq320s2qi6cqn0qc32y9yl2wdwj518aq8bds78yqqx2";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "Patchwork";
+    exec = "patchwork";
+    icon = "$out/share/patchwork/";
+    comment = "Decentralized messanging and sharing app"; 
+    desktopName = "Patchwork";
+    genericName = "Patchwork";
+    categories = "Network;";
+  };
+
+  phases = [ "unpackPhase" "installPhase" "fixupPhase"];
+
+  buildIntputs = [ pythonPackages.binwalk p7zip ];
+
+  binwalk = "${pythonPackages.binwalk}/bin/binwalk";
+
+  unpackPhase = ''
+    export HOME=$(pwd) # binwalk seems unhappy without this...
+    ${binwalk} $src --quiet -D 'squashfs:.squashfs:7z x %e'
+    '';
+
+  installPhase = ''
+    # 
+    # appName is kind of a hack. Binwalk extracted
+    # the retrieved squashfs in a directory named after the
+    # AppImage name (_$imagename.extracted to be exact),
+    # which itself depends of its name in the nix store.
+    #
+    # I did not find a way to extract the data without this
+    # weird folder name.
+    # 
+    # So we are basically looking for the name of the AppImage drv here (without the .drv)
+    # to predict this directory name.
+    # 
+    appName=$(basename -s .drv $src)
+    mkdir -p $out/{libexec,bin,share/patchwork}
+    cd _$appName.extracted
+    cp ssb-patchwork.png $out/share/patchwork/patchwork.png
+    cp -r app/* $out/libexec/
+    chmod a+x $out/libexec/ssb-patchwork
+    ln -s $out/libexec/ssb-patchwork $out/bin/patchwork
+  '';
+
+  fixupPhase = ''
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath ${rpath}:$out/libexec \
+      $out/libexec/ssb-patchwork 
+  '';
+
+  meta = {
+    description = "A decentralized messaging and sharing app built on top of Secure Scuttlebutt (SSB)";
+    homepage    = https://github.com/ssbc/patchwork;
+    license     = lib.licenses.agpl3;
+    maintainers = with lib.maintainers; [ cryptix ninjatrappeur ];
+    platforms   = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 887c57031114..c846eb60a622 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4521,6 +4521,8 @@ with pkgs;
 
   patchutils = callPackage ../tools/text/patchutils { };
 
+  patchwork = callPackage ../applications/networking/scuttlebutt/patchwork { };
+
   parted = callPackage ../tools/misc/parted { };
 
   pell = callPackage ../applications/misc/pell { };
