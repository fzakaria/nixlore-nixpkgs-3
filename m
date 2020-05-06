From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-utils: patch to skip make_lazy_default on kde
Date: Wed, 06 May 2020 23:56:07 +0000
Message-ID: <87152.patch.56c627d2f8c4@nixpkgs.nixlore.dev>
In-Reply-To: <87152@nixpkgs.nixlore.dev>
References: <87152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87152/commits/56c627d2f8c4f28eae346f17d768151df10a1cad
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This detection is broken as of kde5, so we need to disable it.

Upstream pr is: https://gitlab.freedesktop.org/xdg/xdg-utils/-/merge_requests/25
---
 pkgs/tools/X11/xdg-utils/default.nix          |  2 +
 .../dont-make-lazy-default-on-kde.patch       | 38 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/X11/xdg-utils/dont-make-lazy-default-on-kde.patch

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index 64b205bada58..d3153540679c 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
   # just needed when built from git
   buildInputs = [ libxslt docbook_xml_dtd_412 docbook_xsl xmlto w3m ];
 
+  patches = [ ./dont-make-lazy-default-on-kde.patch ];
+
   postInstall = stdenv.lib.optionalString mimiSupport ''
     cp ${mimisrc}/xdg-open $out/bin/xdg-open
   '' + ''
diff --git a/pkgs/tools/X11/xdg-utils/dont-make-lazy-default-on-kde.patch b/pkgs/tools/X11/xdg-utils/dont-make-lazy-default-on-kde.patch
new file mode 100644
index 000000000000..70610d55777e
--- /dev/null
+++ b/pkgs/tools/X11/xdg-utils/dont-make-lazy-default-on-kde.patch
@@ -0,0 +1,38 @@
+From 6f2acdff42170204efc141179ef6b88cc70f41f6 Mon Sep 17 00:00:00 2001
+From: Matthew Bauer <mjbauer95@gmail.com>
+Date: Wed, 6 May 2020 15:43:05 -0500
+Subject: [PATCH] =?UTF-8?q?Don=E2=80=99t=20run=20make=5Flazy=5Fdefault=20o?=
+ =?UTF-8?q?n=20KDE?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+make_lazy_default tries to check what the default application is, but
+KDE has its own concept of default which may not match this. Skipping
+it here avoids annoyingly having KDE and xdg-utils become out-of-sync.
+
+Upstream MR: https://gitlab.freedesktop.org/xdg/xdg-utils/-/merge_requests/25 
+---
+ scripts/xdg-desktop-menu.in | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/scripts/xdg-desktop-menu.in b/scripts/xdg-desktop-menu.in
+index 9d837e1..52f1c3d 100644
+--- a/scripts/xdg-desktop-menu.in
++++ b/scripts/xdg-desktop-menu.in
+@@ -609,7 +609,11 @@ for desktop_file in $desktop_files; do
+                 echo "OnlyShowIn=Old;" >> $gnome_dir/$basefile
+             fi
+ 
+-            make_lazy_default "$xdg_dir" "$basefile"
++            detectDE
++
++            if [ "$DE" != "kde" ]; then
++                make_lazy_default "$xdg_dir" "$basefile"
++            fi
+ 
+             umask $save_umask
+             ;;
+-- 
+2.23.3
+
