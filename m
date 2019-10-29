From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-twitch: init at unstable-2019-05-20
Date: Tue, 29 Oct 2019 07:23:32 +0000
Message-ID: <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
In-Reply-To: <72217@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217/commits/58844a268ec3f2d4df628464263be96b150e59b4
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/gnome-twitch/default.nix            | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/video/gnome-twitch/default.nix

diff --git a/pkgs/applications/video/gnome-twitch/default.nix b/pkgs/applications/video/gnome-twitch/default.nix
new file mode 100644
index 000000000000..73c4a22f7a49
--- /dev/null
+++ b/pkgs/applications/video/gnome-twitch/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub
+, pkgconfig, meson, cmake, ninja, wrapGAppsHook
+, libpeas, gtk3, libsoup, json-glib, webkitgtk, glib, glib-networking
+, cairo, clutter-gtk, clutter-gst, epoxy, gstreamer, mpv
+, python3, desktop-file-utils
+, substituteAll
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-twitch-unstable";
+  version = "2019-05-20";
+
+  src = fetchFromGitHub {
+    owner = "vinszent";
+    repo = "gnome-twitch";
+    rev = "8e774a04fdd15fa4c9990918bf89295a232d1715";
+    sha256 = "0pvxfwbv4fms2d0sp43jw83kp1i6gq03kg6gwy8b1fhp473gxrfj";
+  };
+
+  nativeBuildInputs = [ pkgconfig meson cmake ninja wrapGAppsHook python3 ];
+  buildInputs = [
+    libpeas gtk3 libsoup json-glib webkitgtk glib glib-networking
+    cairo clutter-gtk clutter-gst epoxy gstreamer mpv
+  ];
+  mesonFlags = [
+    "-Dbuild-player-backends=gstreamer-cairo,gstreamer-opengl,gstreamer-clutter,mpv-opengl"
+  ];
+  postPatch = ''
+    chmod +x meson_post_install.py
+    patchShebangs meson_post_install.py
+    substituteInPlace meson_post_install.py \
+      --replace "update-desktop-database" \
+                "${desktop-file-utils}/bin/update-desktop-database" \
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Gnome Twitch: enjoy Twitch on your GNU/Linux desktop";
+    homepage = "https://gnome-twitch.vinszent.com";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae495eb019ba..fce7061f5c99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19110,6 +19110,8 @@ in
 
   gnome_mplayer = callPackage ../applications/video/gnome-mplayer { };
 
+  gnome-twitch = callPackage ../applications/video/gnome-twitch { };
+
   gnumeric = callPackage ../applications/office/gnumeric { };
 
   gnunet = callPackage ../applications/networking/p2p/gnunet { };
