From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add the hg version of pygame for python3 support
Date: Fri, 18 Sep 2015 13:46:54 +0000
Message-ID: <9916.patch.66d5183227e2@nixpkgs.nixlore.dev>
In-Reply-To: <9916@nixpkgs.nixlore.dev>
References: <9916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9916/commits/66d5183227e2a8de2be74ab0aa58237482c1fb09
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pygame/py3.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygame/py3.nix

diff --git a/pkgs/development/python-modules/pygame/py3.nix b/pkgs/development/python-modules/pygame/py3.nix
new file mode 100644
index 000000000000..4165c3cc3f99
--- /dev/null
+++ b/pkgs/development/python-modules/pygame/py3.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchhg, buildPythonPackage, pkgconfig, smpeg, libX11
+, SDL, SDL_image, SDL_mixer, SDL_ttf, libpng, libjpeg, portmidi
+, ffmpeg
+}:
+
+buildPythonPackage {
+  name = "pygame-1.9.2";
+
+  src = fetchhg {
+    url = "https://bitbucket.org/pygame/pygame";
+    rev = "8bdcd449963f";
+    sha256 = "1mhwh6lggfiyz22njxxr14p16ms0apfg14n1hmczqh4d6pdz8l2p";
+  };
+
+  buildInputs = [
+    pkgconfig SDL SDL_image SDL_mixer SDL_ttf libpng libjpeg
+    smpeg portmidi libX11 ffmpeg
+  ];
+
+  preConfigure = ''
+    for i in ${SDL_image} ${SDL_mixer} ${SDL_ttf} ${libpng} ${libjpeg} ${portmidi} ${libX11} ${ffmpeg}; do
+      sed -e "/origincdirs =/a'$i/include'," -i config_unix.py
+      sed -e "/origlibdirs =/aoriglibdirs += '$i/lib'," -i config_unix.py
+    done
+
+    LOCALBASE=/ python3 config.py
+  '';
+
+  
+  meta = {
+    description = "Python library for games";
+    homepage = "http://www.pygame.org/";
+    license = stdenv.lib.licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 818a3db8b230..ec23a8532164 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7896,6 +7896,8 @@ let
 
   pygame = callPackage ../development/python-modules/pygame { };
 
+  pygame3 = callPackage ../development/python-modules/pygame/py3.nix { inherit (python3Packages) buildPythonPackage; };
+
   pygobject = pythonPackages.pygobject;
 
   pygobject3 = pythonPackages.pygobject3;
