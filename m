From: "Milan Svoboda" <milan.svoboda@centrum.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add new application: terminal kitty (opengl, c, python)
Date: Sun, 22 Oct 2017 12:53:15 +0000
Message-ID: <30687.patch.f9881aeb4304@nixpkgs.nixlore.dev>
In-Reply-To: <30687@nixpkgs.nixlore.dev>
References: <30687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30687/commits/f9881aeb4304d2ffc53185a077db5224fe28cfc1
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kovidgoyal/kitty.git
---
 pkgs/applications/misc/kitty/default.nix | 39 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/misc/kitty/default.nix

diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
new file mode 100644
index 000000000000..a029de530f0b
--- /dev/null
+++ b/pkgs/applications/misc/kitty/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, pkgs, python3Packages, glfw, libunistring, glew, fontconfig, zlib, pkgconfig, ncurses, imagemagick, makeWrapper }:
+
+with python3Packages;
+buildPythonApplication rec {
+  version = "0.4.0";
+  name = "kitty-${version}";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "kovidgoyal";
+    repo = "kitty";
+    rev = "v${version}";
+    sha256 = "1gvr9l3bgbf87b2ih36zfi5qcga925vjjr8snbak7sgxqzifimij";
+  };
+
+  buildInputs = [ pkgconfig glew fontconfig glfw ncurses libunistring ];
+
+  buildPhase = ''
+    python3 setup.py linux-package
+  '';
+
+  installPhase = ''
+    cd linux-package
+    mkdir -p $out/bin/
+    mkdir -p $out/lib/
+    mkdir -p $out/share
+    cp -r bin/* $out/bin
+    cp -r share/* $out/share/
+    cp -r lib/* $out/lib/
+
+    wrapProgram "$out/bin/kitty" --set PATH "$out/bin:/run/wrappers/bin:/run/current-system/sw/bin:${stdenv.lib.makeBinPath [ imagemagick ]}"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/kovidgoyal/kitty;
+    description = "A modern, hackable, featureful, OpenGL based terminal emulator";
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49fb69b9e3d0..7827eb12c32f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15277,6 +15277,8 @@ with pkgs;
 
   kipi-plugins = libsForQt5.callPackage ../applications/graphics/kipi-plugins { };
 
+  kitty = callPackage ../applications/misc/kitty { };
+
   kiwix = callPackage ../applications/misc/kiwix { };
 
   kmplayer = libsForQt5.callPackage ../applications/video/kmplayer { };
