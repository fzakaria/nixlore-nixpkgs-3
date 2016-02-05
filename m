From: "Patrick Callahan" <pxcallahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add truecolor support for tmux (from upstream master)
Date: Fri, 05 Feb 2016 21:00:34 +0000
Message-ID: <12838.patch.db8ae62b6125@nixpkgs.nixlore.dev>
In-Reply-To: <12838@nixpkgs.nixlore.dev>
References: <12838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12838/commits/db8ae62b6125f8b81161e62e95895da542641617
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux/default.nix                | 8 +++++++-
 pkgs/tools/misc/tmux/tmux-truecolor-gh112.patch | 0
 2 files changed, 7 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/misc/tmux/tmux-truecolor-gh112.patch

diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index aab229c0ad22..e35a7d55af4a 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ncurses, libevent, pkgconfig }:
+{ stdenv, fetchurl, ncurses, libevent, pkgconfig, copyPathToStore }:
 
 stdenv.mkDerivation rec {
   name = "tmux-${version}";
@@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses libevent ];
 
+#  prePatch = ''
+#    sed -e '/256colors.pl/d;d;d' -i 112.diff
+#  '';
+
+  patches = copyPathToStore ./tmux-truecolor-gh112.patch;
+
   configureFlags = [
     "--sysconfdir=/etc"
     "--localstatedir=/var"
diff --git a/pkgs/tools/misc/tmux/tmux-truecolor-gh112.patch b/pkgs/tools/misc/tmux/tmux-truecolor-gh112.patch
new file mode 100644
index 000000000000..e69de29bb2d1
