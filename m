From: "John Chadwick" <johnwchadwick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlrobs: init at tip
Date: Sun, 01 Sep 2019 19:28:28 +0000
Message-ID: <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
In-Reply-To: <67897@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897/commits/ab5502241782756de6a198f12da2925fc956268f
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/wlrobs.nix | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/wlrobs.nix

diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
new file mode 100644
index 000000000000..5bb24002b171
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/wlrobs.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchhg, obs-studio, wayland }:
+
+stdenv.mkDerivation rec {
+  pname = "wlrobs-unstable";
+  version = "2019-08-21";
+  src = fetchhg {
+    url = "https://hg.sr.ht/~scoopta/wlrobs";
+    rev = "82e2b93c6f662dfd9d69f7826c0096bef585c3ae";
+    sha256 = "1d2mlybkwyr0jw6paamazla2a1cyj60bs10i0lk9jclxnp780fy6";
+  };
+  buildInputs = [ obs-studio wayland ];
+  sourceRoot = "hg-archive/Release";
+  installPhase = ''
+    PLUGIN_FOLDER="$out/share/obs/obs-plugins/wlrobs/bin/64bit"
+    mkdir -p "$PLUGIN_FOLDER"
+    install libwlrobs.so "$PLUGIN_FOLDER"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "OBS capture plugin for wlroots-based compositors like Sway";
+    longDescription = ''
+      wlrobs is an OBS Studio plugin for capturing the screen under
+      wlroots-based Wayland compositors such as Sway.
+
+      There is not a wrapper which can supply obs-studio plugins so you have
+      to install the plugin somewhat manually:
+
+      nix-env -iA nixos.wlrobs
+      mkdir -p ~/.config/obs-studio/plugins
+      ln -s ~/.nix-profile/share/obs/obs-plugins/wlrobs ~/.config/obs-studio/plugins/
+    '';
+    homepage = "https://hg.sr.ht/~scoopta/wlrobs";
+    maintainers = with maintainers; [ jchw ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eee4ab705386..c5e7fca2decd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2832,6 +2832,8 @@ in
 
   wev = callPackage ../tools/misc/wev { };
 
+  wlrobs = callPackage ../applications/video/obs-studio/wlrobs.nix { };
+
   wl-clipboard = callPackage ../tools/misc/wl-clipboard { };
 
   z-lua = callPackage ../tools/misc/z-lua { };
