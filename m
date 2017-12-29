From: "Alexander Pushkov" <alexander@notpushk.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waterfox-bin: init at 56.0.1
Date: Fri, 29 Dec 2017 22:21:41 +0000
Message-ID: <33184.patch.c59eccb00840@nixpkgs.nixlore.dev>
In-Reply-To: <33184@nixpkgs.nixlore.dev>
References: <33184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33184/commits/c59eccb00840dccf932e418db5c5caf528f25b0e
X-GitHub-Login: notpushkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |   1 +
 .../browsers/waterfox-bin/default.nix         | 157 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 160 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/waterfox-bin/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 816917397fc5..a2e5ddf2e01a 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -283,6 +283,7 @@
   hrdinka = "Christoph Hrdinka <c.nix@hrdinka.at>";
   htr = "Hugo Tavares Reis <hugo@linux.com>";
   hyphon81 = "Masato Yonekawa <zero812n@gmail.com>";
+  iamale = "Alexander Pushkov <alexander@notpushk.in>";
   iand675 = "Ian Duncan <ian@iankduncan.com>";
   ianwookim = "Ian-Woo Kim <ianwookim@gmail.com>";
   iblech = "Ingo Blechschmidt <iblech@speicherleck.de>";
diff --git a/pkgs/applications/networking/browsers/waterfox-bin/default.nix b/pkgs/applications/networking/browsers/waterfox-bin/default.nix
new file mode 100644
index 000000000000..eefbb198d91c
--- /dev/null
+++ b/pkgs/applications/networking/browsers/waterfox-bin/default.nix
@@ -0,0 +1,157 @@
+{ stdenv, fetchurl, config, makeWrapper, makeDesktopItem
+, alsaLib
+, at_spi2_atk
+, atk
+, cairo
+, cups
+, curl
+, dbus_glib
+, dbus_libs
+, fontconfig
+, freetype
+, gdk_pixbuf
+, glib
+, glibc
+, gst-plugins-base
+, gstreamer
+, gtk2
+, gtk3
+, kerberos
+, libX11
+, libXScrnSaver
+, libXcomposite
+, libXdamage
+, libXext
+, libXfixes
+, libXinerama
+, libXrender
+, libXt
+, libcanberra_gtk2
+, mesa
+, nspr
+, nss
+, pango
+, writeScript
+, xidel
+, coreutils
+, gnused
+, gnugrep
+, gnupg
+}:
+
+with stdenv.lib;
+
+let
+  # Upstream source
+  version = "56.0.1";
+  lang = "en-US";
+
+  srcs = {
+    "x86_64-linux" = fetchurl {
+      url = "https://storage-waterfox.netdna-ssl.com/releases/linux64/installer/waterfox-${version}.${lang}.linux-x86_64.tar.bz2";
+      sha512 = "82e83f375a06dbe94bd5d7aecaa6da246b622574547baf7d54d27371dfdd0f6499f8302d3d24000302897648a112e1c286d1bb7500a91b03fa860645241225d5";
+    };
+  };
+in
+
+stdenv.mkDerivation rec {
+  name = "waterfox-bin-${version}";
+  inherit version;
+
+  src = srcs."${stdenv.system}" or (throw "unsupported system: ${stdenv.system}");
+
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  libPath = makeLibraryPath ([
+    stdenv.cc.cc
+    alsaLib
+    at_spi2_atk
+    atk
+    cairo
+    cups
+    curl
+    dbus_glib
+    dbus_libs
+    fontconfig
+    freetype
+    gdk_pixbuf
+    glib
+    glibc
+    gst-plugins-base
+    gstreamer
+    gtk2
+    gtk3
+    kerberos
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXdamage
+    libXext
+    libXfixes
+    libXinerama
+    libXrender
+    libXt
+    libcanberra_gtk2
+    mesa
+    nspr
+    nss
+    pango
+  ]);
+
+  desktopItem = makeDesktopItem {
+    name = "waterfox";
+    exec = "waterfox";
+    icon = "waterfox";
+    desktopName = "Waterfox";
+    genericName = "Web Browser";
+    mimeType = stdenv.lib.concatStringsSep ";" [
+      "text/html"
+      "text/xml"
+      "application/xhtml+xml"
+      "x-scheme-handler/http"
+      "x-scheme-handler/https"
+      "x-scheme-handler/ftp"
+      "x-scheme-handler/mailto"
+      "x-scheme-handler/webcal"
+      "x-scheme-handler/about"
+      "x-scheme-handler/unknown"
+    ];
+    comment = "Browse the World Wide Web";
+    categories = "Application;Network;WebBrowser;";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = ''
+    mkdir -p "$prefix/opt/waterfox-bin-${version}"
+    tar -xf "${src}" -C "$prefix/opt/waterfox-bin-${version}" --strip-components=1
+
+    mkdir -p "$out/bin"
+    ln -s "$prefix/opt/waterfox-bin-${version}/waterfox" "$out/bin/"
+
+    for executable in \
+      waterfox waterfox-bin plugin-container updater
+    do
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        "$prefix/opt/waterfox-bin-${version}/$executable"
+    done
+
+    wrapProgram "$out/bin/waterfox" \
+      --argv0 "$out/bin/.waterfox-wrapped" \
+      --set LD_LIBRARY_PATH "$libPath" \
+      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:" \
+      --suffix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A web browser (binary package)";
+    homepage = https://www.waterfoxproject.org/;
+    license = {
+      free = false;
+      url = https://www.waterfoxproject.org/terms;
+    };
+    maintainers = with stdenv.lib.maintainers; [ iamale ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef0780d69af1..3ce518321d19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17681,6 +17681,8 @@ with pkgs;
 
   xkbset = callPackage ../tools/X11/xkbset { };
 
+  waterfox-bin = callPackage ../applications/networking/browsers/waterfox-bin { };
+
   win-spice = callPackage ../applications/virtualization/driver/win-spice { };
   win-virtio = callPackage ../applications/virtualization/driver/win-virtio { };
   win-qemu = callPackage ../applications/virtualization/driver/win-qemu { };
