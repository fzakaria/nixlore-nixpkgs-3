From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] invisible-island programs: Fix FTP URL's, use HTTPS, prefer ftp
Date: Sat, 06 Jan 2018 04:17:42 +0000
Message-ID: <33506.patch.9892753a1807@nixpkgs.nixlore.dev>
In-Reply-To: <33506@nixpkgs.nixlore.dev>
References: <33506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33506/commits/9892753a180732f969ae0f38e15d0a83540d0d3b
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTP URL's should use ftp.invisible-island.net.

Signed-off-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/applications/misc/xterm/default.nix               | 5 ++++-
 pkgs/applications/networking/browsers/lynx/default.nix | 5 ++++-
 pkgs/development/libraries/ncurses/default.nix         | 1 +
 pkgs/development/tools/parsing/byacc/default.nix       | 4 ++--
 pkgs/tools/text/diffstat/default.nix                   | 5 ++++-
 pkgs/tools/text/mawk/default.nix                       | 5 ++++-
 6 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/xterm/default.nix b/pkgs/applications/misc/xterm/default.nix
index 9e64557838eb..ca26b35f29e9 100644
--- a/pkgs/applications/misc/xterm/default.nix
+++ b/pkgs/applications/misc/xterm/default.nix
@@ -6,7 +6,10 @@ stdenv.mkDerivation rec {
   name = "xterm-330";
 
   src = fetchurl {
-    url = "http://invisible-mirror.net/archives/xterm/${name}.tgz";
+    urls = [
+     "ftp://ftp.invisible-island.net/xterm/${name}.tgz"
+     "https://invisible-mirror.net/archives/xterm/${name}.tgz"
+   ];
     sha256 = "1psnfmqd23v9gxj8a98nzrgvymrk0p1whwqi92gy15bbkzrgkvks";
   };
 
diff --git a/pkgs/applications/networking/browsers/lynx/default.nix b/pkgs/applications/networking/browsers/lynx/default.nix
index 0f6c4ed36d40..b1f9b0a16952 100644
--- a/pkgs/applications/networking/browsers/lynx/default.nix
+++ b/pkgs/applications/networking/browsers/lynx/default.nix
@@ -12,7 +12,10 @@ stdenv.mkDerivation rec {
   version = "2.8.9dev.16";
 
   src = fetchurl {
-    url = "http://invisible-mirror.net/archives/lynx/tarballs/lynx${version}.tar.bz2";
+    urls = [
+      "ftp://ftp.invisible-island.net/lynx/tarballs/lynx${version}.tar.bz2"
+      "https://invisible-mirror.net/archives/lynx/tarballs/lynx${version}.tar.bz2"
+    ];
     sha256 = "1j0vx871ghkm7fgrafnvd2ml3ywcl8d3gyhq02fhfb851c88lc84";
   };
 
diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index f6f2ea35d2a4..1733c1dd6d24 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
     sha256 = "0fsn7xis81za62afan0vvm38bvgzg5wfmv1m86flqcj0nj7jjilh";
   } else {
     urls = [
+      "https://invisible-mirror.net/archives/ncurses/current/${name}.tgz"
       "http://mirror.jax.hugeserver.com/archlinux/other/ncurses/${name}.tgz"
       "http://kuiper.mirrorservice.org/sites/lynx.invisible-island.net/ncurses/current/${name}.tgz"
       "ftp://ftp.invisible-island.net/ncurses/current/${name}.tgz"
diff --git a/pkgs/development/tools/parsing/byacc/default.nix b/pkgs/development/tools/parsing/byacc/default.nix
index c34eb9fc7084..ce8f7de1bbb8 100644
--- a/pkgs/development/tools/parsing/byacc/default.nix
+++ b/pkgs/development/tools/parsing/byacc/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "ftp://invisible-island.net/byacc/${name}.tgz"
-      "http://invisible-mirror.net/archives/byacc/${name}.tgz"
+      "ftp://ftp.invisible-island.net/byacc/${name}.tgz"
+      "https://invisible-mirror.net/archives/byacc/${name}.tgz"
     ];
     sha256 = "90b768d177f91204e6e7cef226ae1dc7cac831b625774cebd3e233a917754f91";
   };
diff --git a/pkgs/tools/text/diffstat/default.nix b/pkgs/tools/text/diffstat/default.nix
index cfc1d4badbdd..d106d140a67e 100644
--- a/pkgs/tools/text/diffstat/default.nix
+++ b/pkgs/tools/text/diffstat/default.nix
@@ -4,7 +4,10 @@ stdenv.mkDerivation rec {
   name = "diffstat-1.61";
 
   src = fetchurl {
-    url = "ftp://invisible-island.net/diffstat/${name}.tgz";
+    urls = [
+      "ftp://ftp.invisible-island.net/diffstat/${name}.tgz"
+      "https://invisible-mirror.net/archives/diffstat/${name}.tgz"
+    ];
     sha256 = "1vjmda2zfjxg0qkaj8hfqa8g6bfwnn1ja8696rxrjgqq4w69wd95";
   };
 
diff --git a/pkgs/tools/text/mawk/default.nix b/pkgs/tools/text/mawk/default.nix
index 8840130dde50..3972a39f5c96 100644
--- a/pkgs/tools/text/mawk/default.nix
+++ b/pkgs/tools/text/mawk/default.nix
@@ -4,7 +4,10 @@ stdenv.mkDerivation rec {
   name = "mawk-1.3.4-20161120";
 
   src = fetchurl {
-    url = "ftp://invisible-island.net/mawk/${name}.tgz";
+    urls = [
+      "ftp://ftp.invisible-island.net/mawk/${name}.tgz"
+      "https://invisible-mirror.net/archives/mawk/${name}.tgz"
+    ];
     sha256 = "07hc33g2ip7463dravsiz0zwfc8vy4y4jxqvp7rz3hb896xw27in";
   };
 
