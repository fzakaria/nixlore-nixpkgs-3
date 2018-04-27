From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocketchat: init at 2.10.5
Date: Fri, 27 Apr 2018 13:58:37 +0000
Message-ID: <39604.patch.13e7bb508f2c@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604/commits/13e7bb508f2c5ca0aeb98d6cd4f6a42c3ae20dc1
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../instant-messengers/rocketchat/default.nix | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/rocketchat/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5f47c859a8ec..073bd493ffbe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1577,6 +1577,11 @@
     email = "t@larkery.com";
     name = "Tom Hinton";
   };
+  hlolli = {
+    email = "hlolli@gmail.com";
+    github = "hlolli";
+    name = "Hlöðver Sigurðsson";
+  };
   hodapp = {
     email = "hodapp87@gmail.com";
     github = "Hodapp87";
diff --git a/pkgs/applications/networking/instant-messengers/rocketchat/default.nix b/pkgs/applications/networking/instant-messengers/rocketchat/default.nix
new file mode 100644
index 000000000000..3365b9a13ba6
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/rocketchat/default.nix
@@ -0,0 +1,83 @@
+{ stdenv, fetchurl, dpkg, alsaLib, atk, cairo, 
+  cups, curl, dbus, expat, fontconfig, freetype, glib,
+  gnome2, libnotify, libxcb, nspr, nss, systemd, xorg 
+}:
+
+let version = "2.10.5";
+    rpath = stdenv.lib.makeLibraryPath  [ 
+      alsaLib
+      atk
+      cairo
+      cups
+      curl
+      dbus
+      expat
+      fontconfig
+      freetype
+      glib
+      gnome2.GConf
+      gnome2.gdk_pixbuf
+      gnome2.gtk
+      gnome2.pango
+      libnotify
+      libxcb
+      nspr
+      nss
+      stdenv.cc.cc
+      systemd
+      
+      xorg.libxkbfile
+      xorg.libX11
+      xorg.libXcomposite
+      xorg.libXcursor
+      xorg.libXdamage
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXi
+      xorg.libXrandr
+      xorg.libXrender
+      xorg.libXtst
+      xorg.libXScrnSaver ] + ":${stdenv.cc.cc.lib}/lib64";
+
+    src = fetchurl {
+                     url = "https://github.com/RocketChat/Rocket.Chat.Electron/releases/download/${version}/rocketchat_${version}_amd64.deb";
+                     sha256 = "907de38c44a1663223bd43cc63b2a1347d9e08c72e248c736f9c88b995ddf583";
+                   };
+
+in stdenv.mkDerivation {
+   name = "rocketchat-${version}";
+   inherit src;
+   buildInputs = [ dpkg ];
+   unpackPhase = true;
+
+   buildCommand = ''
+    mkdir -p $out $out/bin $out/lib
+    dpkg -x $src $out
+    mv $out/usr/share $out/share
+    mv $out/opt/Rocket.Chat+ $out/lib/rocketchat
+    rm -rf $out/usr $out/opt
+
+    # Otherwise it looks "suspicious"
+    chmod -R g-w $out
+
+    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
+      patchelf --set-rpath ${rpath}:$out/lib/rocketchat $file || true
+    done
+
+    ln -s $out/lib/rocketchat/rocketchat $out/bin/rocketchat
+
+    # Fix the desktop link
+    substituteInPlace $out/share/applications/rocketchat.desktop \
+      --replace /opt/Rocket.Chat+/rocketchat $out/bin/rocketchat
+    
+  '';
+   
+  meta = with stdenv.lib; {
+    description = "Desktop client for Rocket.Chat";
+    homepage = https://rocket.chat;
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a582ffa2eec4..2451da2e6084 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16958,6 +16958,8 @@ with pkgs;
 
   ptex = callPackage ../development/libraries/ptex {};
 
+  rocketchat = callPackage ../applications/networking/instant-messengers/rocketchat {};
+
   rssguard = libsForQt5.callPackage ../applications/networking/feedreaders/rssguard { };
 
   scudcloud = callPackage ../applications/networking/instant-messengers/scudcloud { };
