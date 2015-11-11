From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkcast: init at 2015-03-13
Date: Wed, 11 Nov 2015 19:09:14 +0000
Message-ID: <10975.patch.bc9ec42958a6@nixpkgs.nixlore.dev>
In-Reply-To: <10975@nixpkgs.nixlore.dev>
References: <10975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10975/commits/bc9ec42958a6fd2143e06722e5d958ac6d64d7cc
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

newcast does not work due to
https://github.com/KeyboardFire/mkcast/issues/30

closes #6333
---
 pkgs/applications/video/mkcast/default.nix | 37 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/video/mkcast/default.nix

diff --git a/pkgs/applications/video/mkcast/default.nix b/pkgs/applications/video/mkcast/default.nix
new file mode 100644
index 000000000000..c029e90f49cf
--- /dev/null
+++ b/pkgs/applications/video/mkcast/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, wmctrl, pythonPackages, byzanz
+, xdpyinfo, makeWrapper, gtk, xorg, gnome3 }:
+
+stdenv.mkDerivation rec {
+  name = "mkcast-2015-03-13";
+
+  src = fetchFromGitHub {
+    owner = "KeyboardFire";
+    repo = "mkcast";
+    rev = "cac22cb6c6f8ec2006339698af5e9199331759e0";
+    sha256 = "15wp3n3z8gw7kjdxs4ahda17n844awhxsqbql5ipsdhqfxah2d8p";
+  };
+
+  buildInputs = with pythonPackages; [ makeWrapper pygtk gtk xlib ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    for f in $out/bin/*; do #*/
+      wrapProgram $f --prefix PATH : "${xdpyinfo}/bin:${wmctrl}/bin/:${byzanz}/bin/:${gnome3.gnome_terminal}/bin/:$out/bin"
+    done
+
+    rm -r screenkey/.bzr
+    cp -R screenkey $out/bin
+
+    wrapProgram $out/bin/screenkey/screenkey \
+      --prefix PATH : "${xorg.xmodmap}/bin"\
+      --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A tool for creating GIF screencasts of a terminal, with key presses overlaid";
+    homepage = https://github.com/KeyboardFire/mkcast;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ iElectric pSub ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cce50022612..62e4dfc1edd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2025,6 +2025,8 @@ let
 
   most = callPackage ../tools/misc/most { };
 
+  mkcast = callPackage ../applications/video/mkcast { };
+
   multitail = callPackage ../tools/misc/multitail { };
 
   netperf = callPackage ../applications/networking/netperf { };
