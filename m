From: "Chris Rendle-Short" <chris@killred.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-mpv: 0.13 -> 0.16
Date: Sat, 15 Jun 2019 22:11:33 +0000
Message-ID: <63179.patch.28070039aea7@nixpkgs.nixlore.dev>
In-Reply-To: <63179@nixpkgs.nixlore.dev>
References: <63179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63179/commits/28070039aea7972f19c2264c1d8406e6a754165f
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/gnome-mpv/appdata-validate.patch    | 11 +++++++++++
 pkgs/applications/video/gnome-mpv/default.nix | 19 ++++++++++---------
 2 files changed, 21 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/video/gnome-mpv/appdata-validate.patch

diff --git a/pkgs/applications/video/gnome-mpv/appdata-validate.patch b/pkgs/applications/video/gnome-mpv/appdata-validate.patch
new file mode 100644
index 000000000000..45721d2b72e9
--- /dev/null
+++ b/pkgs/applications/video/gnome-mpv/appdata-validate.patch
@@ -0,0 +1,11 @@
+--- a/data/meson.build
++++ b/data/meson.build
+@@ -43,7 +43,7 @@ configure_file(
+ 
+ appstream_util = find_program('appstream-util', required: false)
+ if appstream_util.found()
+-  test('Validate appstream file', appstream_util, args: ['validate', appdata])
++  test('Validate appstream file', appstream_util, args: ['validate', '--nonet', appdata])
+ endif
+ 
+ desktop_file_validate = find_program('desktop-file-validate', required: false)
diff --git a/pkgs/applications/video/gnome-mpv/default.nix b/pkgs/applications/video/gnome-mpv/default.nix
index 75a299d46c7d..e734922b1c78 100644
--- a/pkgs/applications/video/gnome-mpv/default.nix
+++ b/pkgs/applications/video/gnome-mpv/default.nix
@@ -4,21 +4,22 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-mpv-${version}";
-  version = "0.13";
+  pname = "gnome-mpv";
+  version = "0.16";
 
   src = fetchFromGitHub {
-    owner = "gnome-mpv";
-    repo = "gnome-mpv";
-    rev = "0d73b33d60050fd32bf8fae77d831548970a0b69"; # upstream forgot to update appdata
-    # rev = "v${version}";
-    sha256 = "1cjhw3kz163iwj2japhnv354i1lr112xyyfkxw82cwy2554cfim4";
+    owner = "celluloid-player";
+    repo = "celluloid";
+    rev = "v${version}";
+    sha256 = "1fj5mr1dwd07jpnigk7z85xdm6yaf7spbvf60aj3mz12m05b1b2w";
   };
 
   nativeBuildInputs = [ meson ninja python3 appstream-glib gettext pkgconfig desktop-file-utils wrapGAppsHook ];
   buildInputs = [ epoxy glib gtk3 mpv ];
 
-  enableParallelBuilding = true;
+  patches = [
+    ./appdata-validate.patch
+  ];
 
   postPatch = ''
     patchShebangs meson_post_install.py
@@ -35,7 +36,7 @@ stdenv.mkDerivation rec {
       allowing access to mpv's powerful playback capabilities through an
       easy-to-use user interface.
     '';
-    homepage = https://github.com/gnome-mpv/gnome-mpv;
+    homepage = "https://github.com/celluloid-player/celluloid";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
