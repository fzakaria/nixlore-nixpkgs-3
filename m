From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gamehub: init at 0.13.1-47-dev
Date: Fri, 29 Mar 2019 10:56:28 +0000
Message-ID: <58530.patch.1214c07ccfc0@nixpkgs.nixlore.dev>
In-Reply-To: <58530@nixpkgs.nixlore.dev>
References: <58530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58530/commits/1214c07ccfc0a69fd4e99fad0d0a7219b5791676
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-install-script-that-hardcodes-paths.patch | 11 +++++
 pkgs/games/gamehub/default.nix                | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/games/gamehub/0001-Remove-post-install-script-that-hardcodes-paths.patch
 create mode 100644 pkgs/games/gamehub/default.nix

diff --git a/pkgs/games/gamehub/0001-Remove-post-install-script-that-hardcodes-paths.patch b/pkgs/games/gamehub/0001-Remove-post-install-script-that-hardcodes-paths.patch
new file mode 100644
index 000000000000..79642d1a1bf0
--- /dev/null
+++ b/pkgs/games/gamehub/0001-Remove-post-install-script-that-hardcodes-paths.patch
@@ -0,0 +1,11 @@
+diff --git a/meson.build b/meson.build
+index 25f3e1a..18b43bd 100644
+--- a/meson.build
++++ b/meson.build
+@@ -36,4 +36,5 @@ subdir('src')
+ subdir('src')
+ subdir('po')
+
+-meson.add_install_script('meson/post_install.py')
++# This does not work for nixos; it hard-codes paths
++# meson.add_install_script('meson/post_install.py')
diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
new file mode 100644
index 000000000000..5818770e8ac3
--- /dev/null
+++ b/pkgs/games/gamehub/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, meson, ninja, pkgconfig, fetchFromGitHub, glib, vala, ctpl
+, libgee, libsoup, fcgi, pantheon, gtk3, webkitgtk, json-glib, sqlite
+, xml2, polkit, gobject-introspection, libunity }:
+
+stdenv.mkDerivation rec {
+  pname = "gamehub";
+  version = "0.13.1-47-dev";
+
+  src = fetchFromGitHub {
+    owner = "tkashkin";
+    repo = pname;
+    rev = version;
+    sha256 = "0yc599rjgh78cdihdagg0r2gb486x1c3vaz7yrf5v9a7fyyrlh1p";
+  };
+
+  patches = [ ./0001-Remove-post-install-script-that-hardcodes-paths.patch ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    vala
+    pantheon.granite
+    gtk3
+    #ctpl
+    glib
+    webkitgtk
+    json-glib
+    libgee
+    libsoup
+    sqlite
+    xml2
+    polkit
+    #fcgi
+    libunity
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://tkashkin.tk/projects/gamehub/;
+    description = "Unified library for all your games, written in Vala using GTK+3";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.nyanloutre ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1240d373dbbb..a84159779b7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20807,6 +20807,8 @@ in
 
   gambatte = callPackage ../games/gambatte { };
 
+  gamehub = callPackage ../games/gamehub { };
+
   garden-of-coloured-lights = callPackage ../games/garden-of-coloured-lights { allegro = allegro4; };
 
   gargoyle = callPackage ../games/gargoyle {
