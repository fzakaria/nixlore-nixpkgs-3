From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crane-gps-watch: init at 20160308
Date: Sun, 02 Oct 2016 08:45:46 +0000
Message-ID: <17877.c250960739@nixpkgs.nixlore.dev>
In-Reply-To: <17877@nixpkgs.nixlore.dev>
References: <17877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17877#issuecomment-250960739
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the version number. There is a python2 script (gps_watch_monitor.py), which requires vte with python support and pygtk - which does not work at the moment for that reason.
``` patch
From e4b07527ab892ce5d362cc2798bdab941c57f2a9 Mon Sep 17 00:00:00 2001
From: Edd Baxter <pieceredd@gmail.com>
Date: Sun, 21 Aug 2016 01:39:03 +0100
Subject: [PATCH] crane-gps-watch: init at 2016-03-08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jörg Thalheim <joerg@higgsboson.tk>
---
 lib/maintainers.nix                                |  1 +
 pkgs/applications/misc/crane-gps-watch/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix                    |  2 ++
 3 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/misc/crane-gps-watch/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 08d6c8a..a2790c2 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -12,6 +12,7 @@
   abbradar = "Nikolay Amiantov <ab@fmap.me>";
   aboseley = "Adam Boseley <adam.boseley@gmail.com>";
   abuibrahim = "Ruslan Babayev <ruslan@babayev.com>";
+  AcouBass = "Edd Baxter <pieceredd@gmail.com>";
   acowley = "Anthony Cowley <acowley@gmail.com>";
   adev = "Adrien Devresse <adev@adev.name>";
   Adjective-Object = "Maxwell Huang-Hobbs <mhuan13@gmail.com>";
diff --git a/pkgs/applications/misc/crane-gps-watch/default.nix b/pkgs/applications/misc/crane-gps-watch/default.nix
new file mode 100644
index 0000000..d637478
--- /dev/null
+++ b/pkgs/applications/misc/crane-gps-watch/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "crane-gps-watch-${version}";
+  version = "2016-03-08";
+  src = fetchFromGitHub {
+    owner = "mru00";
+    repo = "crane_gps_watch";
+    rev = "221f99dc2925a07658f7b6e01789ced1a18cc08c";
+    sha256 = "0ji50yg85a114pdvw8k5jgfxq312frlxq67bazfaws9mkhnkpi9v";
+  };
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "Crane GPS Watch client";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ maintainers.AcouBass ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5132a67..92ffc3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -748,6 +748,8 @@ in

   cpulimit = callPackage ../tools/misc/cpulimit { };

+  crane-gps-watch = callPackage ../applications/misc/crane-gps-watch { };
+
   contacts = callPackage ../tools/misc/contacts { };

   coturn = callPackage ../servers/coturn { };
-- 
2.10.0

```
