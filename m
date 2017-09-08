From: "PanAeon" <vitalii.voloshyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add skypeforlinux 8.6.76.56247 (preview)
Date: Fri, 08 Sep 2017 16:03:53 +0000
Message-ID: <29123.patch.590fe3bae163@nixpkgs.nixlore.dev>
In-Reply-To: <29123@nixpkgs.nixlore.dev>
References: <29123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29123/commits/590fe3bae163c647fdbcdb7c0f0789a2b3299f4f
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upgrade skypeforlinux to 5.5.0.1
---
 .../skypeforlinux/default.nix                 | 206 ++++++++++--------
 pkgs/top-level/all-packages.nix               |   8 +-
 2 files changed, 119 insertions(+), 95 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index 37bbfef65bba..df33c85d2a88 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -4,103 +4,121 @@
 
 let
 
-  version = "5.4.0.1";
-
-  rpath = stdenv.lib.makeLibraryPath [
-    alsaLib
-    atk
-    cairo
-    cups
-    curl
-    dbus
-    expat
-    fontconfig
-    freetype
-    glib
-    libsecret
-    glibc
-    libstdcxx5
-
-    gnome2.GConf
-    gnome2.gdk_pixbuf
-    gnome2.gtk
-    gnome2.pango
-
-    gnome2.gnome_keyring
-
-    libnotify
-    nspr
-    nss
-    stdenv.cc.cc
-    systemd
-    libv4l
-
-    xorg.libxkbfile
-    xorg.libX11
-    xorg.libXcomposite
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXi
-    xorg.libXrandr
-    xorg.libXrender
-    xorg.libXtst
-    xorg.libXScrnSaver
-    xorg.libxcb
-  ] + ":${stdenv.cc.cc.lib}/lib64";
-
-  src =
-    if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb";
-        sha256 = "1idjgmn0kym7jml30xq6zrcp8qinx64kgnxlw8m0ys4z6zlw0c8z";
-      }
-    else
-      throw "Skype for linux is not supported on ${stdenv.system}";
-
-in stdenv.mkDerivation {
-  name = "skypeforlinux-${version}";
-
-  system = "x86_64-linux";
-
-  inherit src;
-
-  buildInputs = [ dpkg makeWrapper ];
-
-  unpackPhase = "true";
-  installPhase = ''
-    mkdir -p $out
-    dpkg -x $src $out
-    cp -av $out/usr/* $out
-    rm -rf $out/opt $out/usr
-    rm $out/bin/skypeforlinux
-
-    # Otherwise it looks "suspicious"
-    chmod -R g-w $out
-  '';
-
-  postFixup = ''
-    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* -or -name \*.node\* \) ); do
+  skype = {version, sha256, ...}:
+    let
+      rpath = stdenv.lib.makeLibraryPath [
+             alsaLib
+             atk
+             cairo
+             cups
+             curl
+             dbus
+             expat
+             fontconfig
+             freetype
+             glib
+             libsecret
+             glibc
+             libstdcxx5
+         
+             gnome2.GConf
+             gnome2.gdk_pixbuf
+             gnome2.gtk
+             gnome2.pango
+         
+             gnome2.gnome_keyring
+         
+             libnotify
+             nspr
+             nss
+             stdenv.cc.cc
+             systemd
+             libv4l
+         
+             xorg.libxkbfile
+             xorg.libX11
+             xorg.libXcomposite
+             xorg.libXcursor
+             xorg.libXdamage
+             xorg.libXext
+             xorg.libXfixes
+             xorg.libXi
+             xorg.libXrandr
+             xorg.libXrender
+             xorg.libXtst
+             xorg.libXScrnSaver
+             xorg.libxcb
+           ] + ":${stdenv.cc.cc.lib}/lib64";
+         
+      src =
+             if stdenv.system == "x86_64-linux" then
+               fetchurl {
+                 url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb";
+                 sha256 = sha256;
+               }
+             else
+               throw "Skype for linux is not supported on ${stdenv.system}";
+         
+      in stdenv.mkDerivation {
+           name = "skypeforlinux-${version}";
+         
+           system = "x86_64-linux";
+         
+           inherit src;
+         
+           buildInputs = [ dpkg makeWrapper ];
+         
+           unpackPhase = "true";
+           installPhase = ''
+             mkdir -p $out
+             dpkg -x $src $out
+             cp -av $out/usr/* $out
+             rm -rf $out/opt $out/usr
+             rm $out/bin/skypeforlinux
+         
+             # Otherwise it looks "suspicious"
+             chmod -R g-w $out
+         
+             
+           '';
+         
+           postFixup = ''
+
+              for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* -or -name \*.node\* \) ); do
                 patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
                 patchelf --set-rpath ${rpath}:$out/share/skypeforlinux $file || true
-    done
-
-    ln -s "$out/share/skypeforlinux/skypeforlinux" "$out/bin/skypeforlinux"
-
-    # Fix the desktop link
-    substituteInPlace $out/share/applications/skypeforlinux.desktop \
-      --replace /usr/bin/ $out/bin/ \
-      --replace /usr/share/ $out/share/
-
-  '';
+              done
+         
+             ln -s "$out/share/skypeforlinux/skypeforlinux" "$out/bin/skypeforlinux"
+         
+             # Fix the desktop link
+             substituteInPlace $out/share/applications/skypeforlinux.desktop \
+               --replace /usr/bin/ $out/bin/ \
+               --replace /usr/share/ $out/share/
+         
+           '';
+         
+           meta = with stdenv.lib; {
+             description = "Linux client for skype";
+             homepage = https://www.skype.com;
+             license = licenses.unfree;
+             maintainers = with stdenv.lib.maintainers; [ panaeon ];
+             platforms = [ "x86_64-linux" ];
+           };
+      };
+
+  
+
+in {
+  skypeforlinux_5_x = skype {
+    version = "5.5.0.1";
+    sha256 = "1r65qlsjwp0n0fmlhvbp71h03b3x73r26jk9f4q687sjqnzmkvcr";
+  };
 
-  meta = with stdenv.lib; {
-    description = "Linux client for skype";
-    homepage = https://www.skype.com;
-    license = licenses.unfree;
-    maintainers = with stdenv.lib.maintainers; [ panaeon ];
-    platforms = [ "x86_64-linux" ];
+  skypeforlinux_8_x = skype {
+    version = "8.9.76.64297";
+    sha256 = "19w3zycq8pib1iikrll5alqy0db7v4wvc0njhd6790spcy6y4chr";
   };
 }
+     
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c089cc71e6b2..f91bf1c168d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16133,7 +16133,13 @@ with pkgs;
 
   siproxd = callPackage ../applications/networking/siproxd { };
 
-  skypeforlinux = callPackage ../applications/networking/instant-messengers/skypeforlinux { };
+  inherit (callPackage ../applications/networking/instant-messengers/skypeforlinux {})
+    skypeforlinux_5_x
+    skypeforlinux_8_x
+  ;
+
+
+  skypeforlinux = skypeforlinux_5_x;
 
   skype4pidgin = callPackage ../applications/networking/instant-messengers/pidgin-plugins/skype4pidgin { };
 
