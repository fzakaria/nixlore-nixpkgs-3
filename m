From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] xdg-utils: patch xdg-open to use KDE 5 tools
Date: Thu, 15 Jan 2015 16:15:54 +0000
Message-ID: <5786.patch.dfe1dc0c02dc@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786/commits/dfe1dc0c02dc5445fb002cb63e7310c4d56953bb
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...g-open-recognize-KDE_SESSION_VERSION.patch | 25 +++++++++++++++++++
 pkgs/tools/X11/xdg-utils/default.nix          |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/X11/xdg-utils/0001-xdg-open-recognize-KDE_SESSION_VERSION.patch

diff --git a/pkgs/tools/X11/xdg-utils/0001-xdg-open-recognize-KDE_SESSION_VERSION.patch b/pkgs/tools/X11/xdg-utils/0001-xdg-open-recognize-KDE_SESSION_VERSION.patch
new file mode 100644
index 000000000000..e7dcf2918672
--- /dev/null
+++ b/pkgs/tools/X11/xdg-utils/0001-xdg-open-recognize-KDE_SESSION_VERSION.patch
@@ -0,0 +1,25 @@
+From 2059662f6bd5de59144d6825d93cb5783110cd97 Mon Sep 17 00:00:00 2001
+From: Thomas Tuegel <ttuegel@gmail.com>
+Date: Sat, 24 Jan 2015 17:07:50 -0600
+Subject: [PATCH] xdg-open: recognize KDE_SESSION_VERSION
+
+---
+ scripts/xdg-open | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/scripts/xdg-open b/scripts/xdg-open
+index b8db0aa..9fcf458 100755
+--- a/scripts/xdg-open
++++ b/scripts/xdg-open
+@@ -341,7 +341,7 @@ open_kde()
+     if kde-open -v 2>/dev/null 1>&2; then
+         kde-open "$1"
+     else
+-        if [ x"$KDE_SESSION_VERSION" = x"4" ]; then
++        if [ $KDE_SESSION_VERSION -gt 3 ]; then
+             kfmclient openURL "$1"
+         else
+             kfmclient exec "$1"
+-- 
+2.1.4
+
diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index a0b3283bb04c..3e4615609e06 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "00lisw4x43sp189lb7dz46j2l09y5v2fijk3d0sxx3mvwj55a1bv";
   };
 
+  patches = [ ./0001-xdg-open-recognize-KDE_SESSION_VERSION.patch ];
+
   postInstall = ''
     substituteInPlace $out/bin/xdg-mime --replace /usr/bin/file ${file}/bin/file
   '';
