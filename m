From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/73] fix: nemo dbl $out & DESTDIR usage
Date: Tue, 26 Nov 2019 03:10:55 +0000
Message-ID: <74242.patch.eb066d22794e@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/eb066d22794e61ae3c073e69fa75bed557400d20
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/nemo/0001-patch-datadir.patch    |  2 +-
 ...2-patch-remove-update-mime-db-script.patch | 27 +++++++++++++++++++
 pkgs/desktops/cinnamon/nemo/default.nix       |  6 +----
 3 files changed, 29 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/desktops/cinnamon/nemo/0002-patch-remove-update-mime-db-script.patch

diff --git a/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch b/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
index 1ff313c9993a..fb260ef00aa6 100644
--- a/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
+++ b/pkgs/desktops/cinnamon/nemo/0001-patch-datadir.patch
@@ -1,7 +1,7 @@
 From f0fe6625fb607f9ecaa86cb2c6ba233b13bb2f25 Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
 Date: Thu, 28 Nov 2019 22:02:09 +0100
-Subject: [PATCH] patch: datadir
+Subject: [PATCH 1/2] patch: datadir
 
 ---
  libnemo-extension/meson.build | 4 ++--
diff --git a/pkgs/desktops/cinnamon/nemo/0002-patch-remove-update-mime-db-script.patch b/pkgs/desktops/cinnamon/nemo/0002-patch-remove-update-mime-db-script.patch
new file mode 100644
index 000000000000..64978f082e7a
--- /dev/null
+++ b/pkgs/desktops/cinnamon/nemo/0002-patch-remove-update-mime-db-script.patch
@@ -0,0 +1,27 @@
+From 5bda451b0a45489d6326a92b75bf33ca5f77c2a7 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Thu, 28 Nov 2019 22:46:40 +0100
+Subject: [PATCH 2/2] patch: remove update mime db script
+
+---
+ install-scripts/meson_update_mime_database.py | 7 -------
+ 1 file changed, 7 deletions(-)
+
+diff --git a/install-scripts/meson_update_mime_database.py b/install-scripts/meson_update_mime_database.py
+index a997dbc..b77a6e0 100644
+--- a/install-scripts/meson_update_mime_database.py
++++ b/install-scripts/meson_update_mime_database.py
+@@ -1,10 +1,3 @@
+ #!/usr/bin/python3
+ 
+-import os
+-import subprocess
+ 
+-mimedir = os.path.join(os.environ['MESON_INSTALL_PREFIX'], 'share', 'mime')
+-
+-if not os.environ.get('DESTDIR'):
+-    print('Updating mime database...')
+-    subprocess.call(['update-mime-database', mimedir])
+-- 
+2.20.1
+
diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
index a0abccaa72ee..6e9c7f7c31df 100644
--- a/pkgs/desktops/cinnamon/nemo/default.nix
+++ b/pkgs/desktops/cinnamon/nemo/default.nix
@@ -11,11 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0sskq0rssxvna937md446x1489hkhxys1zq03hvl8asjqa259w2q";
   };
 
-  patches = [ ./0001-patch-datadir.patch ];
-
-  preInstallPhases = "exportDestdir";
-
-  exportDestdir = "export DESTDIR=$out";
+  patches = [ ./0001-patch-datadir.patch ./0002-patch-remove-update-mime-db-script.patch ];
 
   NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ];
 
