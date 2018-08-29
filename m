From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finalterm: remove non-working version
Date: Wed, 29 Aug 2018 08:27:10 +0000
Message-ID: <45737.patch.95ee8ff87a8d@nixpkgs.nixlore.dev>
In-Reply-To: <45737@nixpkgs.nixlore.dev>
References: <45737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45737/commits/95ee8ff87a8ddf39c6ac6f110b5ed2d0c24e4fd7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is abandom-ware: https://worldwidemann.com/finally-terminated/
and it coredumps on startup
---
 pkgs/applications/misc/finalterm/default.nix | 65 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 2 files changed, 67 deletions(-)
 delete mode 100644 pkgs/applications/misc/finalterm/default.nix

diff --git a/pkgs/applications/misc/finalterm/default.nix b/pkgs/applications/misc/finalterm/default.nix
deleted file mode 100644
index 2c024b9fe0ed..000000000000
--- a/pkgs/applications/misc/finalterm/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ stdenv, fetchFromGitHub, makeWrapper
-, pkgconfig, cmake, libxml2, vala_0_26, intltool, libmx, gnome3, gtk3, gtk-doc
-, keybinder3, clutter-gtk, libnotify
-, libxkbcommon, xorg, udev
-, bashInteractive
-}:
-
-with stdenv.lib;
-
-stdenv.mkDerivation {
-  name = "finalterm-git-2014-11-15";
-
-  src = fetchFromGitHub {
-    owner = "p-e-w";
-    repo = "finalterm";
-    rev = "39b078b2a96a5c3c9e74f92b1929f383d220ca8b";
-    sha256 = "14viln5nabr39lafg1lzf6ydibz1h5d9346drp435ljxc6wsh21i";
-  };
-
-  nativeBuildInputs = [ pkgconfig cmake intltool makeWrapper ];
-  buildInputs = [
-    vala_0_26 gtk3 gnome3.gnome-common gnome3.libgee
-    gtk-doc clutter-gtk libmx keybinder3 libxml2 libnotify
-    xorg.libpthreadstubs xorg.libXdmcp xorg.libxshmfence
-    libxkbcommon
-  ] ++ optionals stdenv.isLinux [ udev ];
-
-  preConfigure = ''
-    substituteInPlace data/org.gnome.finalterm.gschema.xml \
-      --replace "/bin/bash" "${bashInteractive}/bin/bash"
-
-    cmakeFlagsArray=(
-      -DMINIMAL_FLAGS=ON
-    )
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/gsettings-schemas/$name
-    mv $out/share/glib-2.0 $out/share/gsettings-schemas/$name/
-  '';
-
-  postFixup = ''
-    wrapProgram "$out/bin/finalterm" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
-      --prefix GIO_EXTRA_MODULES : "${getLib gnome3.dconf}/lib/gio/modules" \
-      --prefix XDG_DATA_DIRS : "${gnome3.defaultIconTheme}/share:${gnome3.gtk.out}/share:$out/share:$GSETTINGS_SCHEMAS_PATH"
-  '';
-
-  meta = {
-    homepage = http://finalterm.org;
-    description = "A new breed of terminal emulator";
-    longDescription = ''
-      Final Term is a new breed of terminal emulator.
-
-      It goes beyond mere emulation and understands what is happening inside the shell it is hosting. This allows it to offer features no other terminal can, including:
-
-      - Semantic text menus
-      - Smart command completion
-      - GUI terminal controls
-    '';
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.cstrahan ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 798521ac6f26..45c93abf9aae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19501,8 +19501,6 @@ with pkgs;
     openssl = null;
   };
 
-  finalterm = callPackage ../applications/misc/finalterm { };
-
   roxterm = callPackage ../applications/misc/roxterm {
     inherit (gnome3) gsettings-desktop-schemas vte;
   };
