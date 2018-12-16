From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/36] deepin.startdde: init at 3.11.0
Date: Sun, 16 Dec 2018 19:09:49 +0000
Message-ID: <52403.patch.9b1167cba3dc@nixpkgs.nixlore.dev>
In-Reply-To: <52403@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403/commits/9b1167cba3dcd7ac384f6376a06747d25999b5d9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix          |   1 +
 pkgs/desktops/deepin/startdde/default.nix | 116 ++++++++++++++++++++++
 pkgs/desktops/deepin/startdde/deps.nix    |  39 ++++++++
 3 files changed, 156 insertions(+)
 create mode 100644 pkgs/desktops/deepin/startdde/default.nix
 create mode 100644 pkgs/desktops/deepin/startdde/deps.nix

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 24726b53d789..4e13d702cfb9 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -43,6 +43,7 @@ let
     go-lib = callPackage ./go-lib { };
     qt5dxcb-plugin = callPackage ./qt5dxcb-plugin { };
     qt5integration = callPackage ./qt5integration { };
+    startdde = callPackage ./startdde { };
 
   };
 
diff --git a/pkgs/desktops/deepin/startdde/default.nix b/pkgs/desktops/deepin/startdde/default.nix
new file mode 100644
index 000000000000..1e42b97192cf
--- /dev/null
+++ b/pkgs/desktops/deepin/startdde/default.nix
@@ -0,0 +1,116 @@
+{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, gnome3, alsaLib,
+  pulseaudio, libX11, libXi, gtk3, jq, go-dbus-factory,
+  go-gir-generator, go-lib, dde-api, dbus-factory, dde-daemon,
+  deepin-metacity, deepin-wm, go, deepin, coreutils,
+  deepin-desktop-base, deepin-desktop-schemas, kmod, dde-session-ui,
+  dde-dock, dde-file-manager, deepin-turbo, dde-polkit-agent,
+  libcgroup, pciutils, wrapGAppsHook }:
+
+buildGoPackage rec {
+  name = "${pname}-${version}";
+  pname = "startdde";
+  version = "3.11.0";
+
+  goPackagePath = "pkg.deepin.io/dde/startdde";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "17v00a8781dm48v57lzhnpiz189rbkzx314xd7c47m08myfjvp7f";
+  };
+
+  goDeps = ./deps.nix;
+
+  outputs = [ "out" ];
+
+  nativeBuildInputs = [
+    pkgconfig
+    dbus-factory
+    go-dbus-factory
+    go-gir-generator
+    go-lib
+    dde-api
+    jq
+    wrapGAppsHook
+    deepin.setupHook
+  ];
+
+  buildInputs = [
+    alsaLib
+    dde-daemon
+    dde-dock
+    dde-file-manager
+    dde-polkit-agent
+    dde-session-ui
+    deepin-desktop-schemas
+    deepin-metacity
+    deepin-turbo
+    deepin-wm
+    gnome3.dconf
+    gtk3
+    libX11
+    libXi
+    libcgroup
+    gnome3.gnome-keyring
+    gnome3.libgnome-keyring
+    pciutils
+    pulseaudio
+  ];
+
+  postPatch = ''
+    searchHardCodedPaths
+    patchShebangs .
+     fixPath ${coreutils}            /bin/ls                                   copyfile_test.go
+     fixPath $out                    /etc/X11                                  Makefile
+     fixPath ${deepin-desktop-base}  /etc/deepin-version                       session.go
+    #fixPath ?                       /etc/deepin-wm-switcher/config.json       wm/switcher_config.go
+    #fixPath ?                       /etc/xdg/autostop                         autostop/autostop.go
+     fixPath ${kmod}                 /sbin/lsmod                               wm/driver.go
+     fixPath ${dde-file-manager}     /usr/bin/dde-desktop                      misc/auto_launch/default.json misc/auto_launch/chinese.json
+     fixPath ${dde-dock}             /usr/bin/dde-dock                         misc/auto_launch/default.json misc/auto_launch/chinese.json
+     fixPath ${dde-file-manager}     /usr/bin/dde-file-manager                 misc/auto_launch/chinese.json
+     fixPath ${dde-session-ui}       /usr/bin/dde-shutdown                     session.go
+     fixPath ${dde-session-ui}       /usr/lib/deepin-daemon/dde-welcome        utils.go
+     fixPath ${dde-session-ui}       /usr/lib/deepin-daemon/dde-osd            session.go
+     fixPath ${dde-daemon}           /usr/lib/deepin-daemon/dde-session-daemon misc/auto_launch/default.json misc/auto_launch/chinese.json
+     fixPath ${pulseaudio}           /usr/bin/pulseaudio                       sound_effect.go
+     fixPath ${gnome3.gnome-keyring} /usr/bin/gnome-keyring-daemon             session.go
+    #fixPath ?                       /usr/lib/UIAppSched.hooks                 startmanager.go
+     fixPath ${deepin-turbo}         /usr/lib/deepin-turbo/booster-dtkwidget   misc/auto_launch/chinese.json
+    #fixPath ?                       /usr/lib/lightdm/config-error-dialog.sh   misc/deepin-session
+     fixPath ${dde-polkit-agent}     /usr/lib/polkit-1-dde/dde-polkit-agent    watchdog/dde_polkit_agent.go
+    #fixPath ?                       /usr/sbin/lightdm-session                 misc/deepin-session
+     fixPath $out                    /usr/bin/startdde                         misc/deepin-session
+     fixPath $out                    /usr/sbin/deepin-session                  misc/lightdm.conf
+     fixPath $out                    /usr/sbin/deepin-fix-xauthority-perm      misc/lightdm.conf
+     fixPath $out                    /usr/share/startdde/auto_launch.json      launch_group.go
+    #fixPath $out                    /usr/share/startdde/memchecker.json       memchecker/config.go
+    #fixPath ?                       /var/log/Xorg.0.log                       wm/driver.go
+  '';
+
+  buildPhase = ''
+    make -C go/src/${goPackagePath}
+    searchHardCodedPaths $out
+  '';
+
+  installPhase = ''
+    make install PREFIX="$out" -C go/src/${goPackagePath}
+    remove-references-to -t ${go} $out/bin/* $out/sbin/*
+    searchHardCodedPaths $out
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=( --prefix PATH : ${stdenv.lib.makeBinPath [ libcgroup pciutils ]} )
+  '';
+
+  passthru.updateScript = deepin.updateScript { inherit name; };
+
+  meta = with stdenv.lib; {
+    description = "Starter of deepin desktop environment";
+    homepage = https://github.com/linuxdeepin/startdde;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/desktops/deepin/startdde/deps.nix b/pkgs/desktops/deepin/startdde/deps.nix
new file mode 100644
index 000000000000..96571bd62ece
--- /dev/null
+++ b/pkgs/desktops/deepin/startdde/deps.nix
@@ -0,0 +1,39 @@
+# This file was generated by https://github.com/kamilchm/go2nix v1.3.0
+[
+  {
+    goPackagePath = "github.com/cryptix/wav";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cryptix/wav";
+      rev = "8bdace674401f0bd3b63c65479b6a6ff1f9d5e44";
+      sha256 = "18nyqv0ic35fs9fny8sj84c00vbxs8mnric6vr6yl42624fh5id6";
+    };
+  }
+  {
+    goPackagePath = "github.com/linuxdeepin/go-x11-client";
+    fetch = {
+      type = "git";
+      url = "https://github.com/linuxdeepin/go-x11-client";
+      rev = "c22b2003577b797880cd2cc6f4df6b16a092cda2";
+      sha256 = "1lbgr6iy3hlg9dl6llls88cpy1v75pkkkppsh4mhjgvgly34wcjq";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "d26f9f9a57f3fab6a695bec0d84433c2c50f8bbf";
+      sha256 = "0yr4y5laqxprfd0lq93c9c64i6h6hvwfg1cyx837h8b85088c51v";
+    };
+  }
+  {
+    goPackagePath = "pkg.deepin.io/lib";
+    fetch = {
+      type = "git";
+      url = "https://github.com/linuxdeepin/go-lib.git";
+      rev = "594e03614489ceebaaf8f9393710f5eea60bcd45";
+      sha256 = "124kyp0j9l2s65qbr8j40pi7l27h80k444bll9wkgfwz1qsbswz3";
+    };
+  }
+]
