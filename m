From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] vdr: get rid of all sed commands and use buildFlags
Date: Sat, 25 Nov 2017 22:28:37 +0000
Message-ID: <32050.patch.9c89ec6ae710@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/9c89ec6ae710b1d1a24be5b0c30c812211fb82bd
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/plugins.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index c04c22cc3fad..6fac96cfebf5 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -83,10 +83,6 @@
 
       substituteInPlace command/markad-standalone.cpp \
         --replace "/var/lib/markad" "$out/var/lib/markad"
-
-      sed -i -e 's,^VDRDIR *=.*,VDRDIR = ${vdr.dev}/include/vdr,' \
-        -e 's,^LIBDIR *=.*,LIBDIR = $(DESTDIR)/lib/vdr,' \
-        -e 's,^LOCALEDIR *=.*,LOCALEDIR = $(DESTDIR)/share/locale,' plugin/Makefile
     '';
 
     preBuild = ''
@@ -97,6 +93,7 @@
       "DESTDIR=$(out)"
       "LIBDIR=$(out)/lib/vdr"
       "VDRDIR=${vdr.dev}/include/vdr"
+      "LOCALEDIR=$(DESTDIR)/share/locale"
     ];
 
     installFlags = buildFlags;
@@ -200,15 +197,13 @@
 
     buildInputs = [ vdr graphicsmagick ];
 
-    buildFlags = [ "DESTDIR=$(out)" ];
-
-    postPatch = ''
-      sed -i Makefile \
-        -e 's,IMAGELIB = imagemagick,IMAGELIB = graphicsmagic,' \
-        -e 's,^VDRDIR *=.*,VDRDIR = ${vdr.dev}/include/vdr,' \
-        -e 's,^LOCALEDIR *=.*,LOCALEDIR = $(DESTDIR)/share/locale,' \
-        -e 's,^LIBDIR *=.*,LIBDIR = $(DESTDIR)/lib/vdr,'
-    '';
+    buildFlags = [
+      "DESTDIR=$(out)"
+      "IMAGELIB=graphicsmagic"
+      "VDRDIR=${vdr.dev}/include/vdr"
+      "LOCALEDIR=$(DESTDIR)/share/locale"
+      "LIBDIR=$(DESTDIR)/lib/vdr"
+    ];
 
     preBuild = ''
       mkdir -p $out/lib/vdr
