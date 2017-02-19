From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/50] kde4: Move packages not part of KDE 4
Date: Sun, 19 Feb 2017 00:47:17 +0000
Message-ID: <22977.patch.6a51739f59e5@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977/commits/6a51739f59e58a4dbcd1b2bb5f72149f73e9e912
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To comply with upstream's request, only packages released as part of KDE 4 will
be in the kde4 set.
---
 pkgs/top-level/all-packages.nix | 71 +++++++++++++++------------------
 1 file changed, 32 insertions(+), 39 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff7d7995bb18..d1eb612123a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3508,8 +3508,6 @@ with pkgs;
 
   ps3netsrv = callPackage ../servers/ps3netsrv { };
 
-  psi = callPackage ../applications/networking/instant-messengers/psi { };
-
   psmisc = callPackage ../os-specific/linux/psmisc { };
 
   pssh = callPackage ../tools/networking/pssh { };
@@ -6543,6 +6541,8 @@ with pkgs;
 
   lttv = callPackage ../development/tools/misc/lttv { };
 
+  massif-visualizer = kde4.callPackage ../development/tools/analysis/massif-visualizer { };
+
   maven = maven3;
   maven3 = callPackage ../development/tools/build-managers/apache-maven { };
 
@@ -12519,6 +12519,10 @@ with pkgs;
     tcl = tcl-8_5;
   };
 
+  amarok = kde4.callPackage ../applications/audio/amarok {
+    ffmpeg = ffmpeg_2;
+  };
+
   AMB-plugins = callPackage ../applications/audio/AMB-plugins { };
 
   ams-lv2 = callPackage ../applications/audio/ams-lv2 { };
@@ -12728,6 +12732,11 @@ with pkgs;
 
   calibre = qt5.callPackage ../applications/misc/calibre { };
 
+  calligra = kde4.callPackage ../applications/office/calligra {
+    vc = vc_0_7;
+    oxygen_icons = kde5.oxygen-icons5;
+  };
+
   camlistore = callPackage ../applications/misc/camlistore { };
 
   canto-curses = callPackage ../applications/networking/feedreaders/canto-curses { };
@@ -13970,8 +13979,16 @@ with pkgs;
     boost = boost155;
   };
 
+  k3b-original = lowPrio (kde4.callPackage ../applications/misc/k3b { });
+
+  k3b = kde4.callPackage ../applications/misc/k3b/wrapper.nix { };
+
   k9copy = qt5.callPackage ../applications/video/k9copy {};
 
+  kadu = kde4.callPackage ../applications/networking/instant-messengers/kadu { };
+
+  kde-telepathy = kde4.callPackage ../applications/networking/instant-messengers/telepathy/kde {};
+
   kdeconnect = qt5.callPackage ../applications/misc/kdeconnect { };
 
   kdecoration-viewer = kde5.callPackage ../tools/misc/kdecoration-viewer {};
@@ -13994,6 +14011,8 @@ with pkgs;
 
   keymon = callPackage ../applications/video/key-mon { };
 
+  kgraphviewer = kde4.callPackage ../applications/graphics/kgraphviewer { };
+
   khal = callPackage ../applications/misc/khal { };
 
   khard = callPackage ../applications/misc/khard { };
@@ -14015,6 +14034,8 @@ with pkgs;
     stdenv = overrideCC stdenv gcc49;
   };
 
+  kmplayer = kde4.callPackage ../applications/video/kmplayer { };
+
   konversation = qt5.callPackage ../applications/networking/irc/konversation { };
 
   krita = qt5.callPackage ../applications/graphics/krita {
@@ -14022,6 +14043,8 @@ with pkgs;
     openjpeg = openjpeg_1;
   };
 
+  krusader = kde4.callPackage ../applications/misc/krusader { };
+
   ksuperkey = callPackage ../tools/X11/ksuperkey { };
 
   ktorrent = qt5.callPackage ../applications/networking/p2p/ktorrent { };
@@ -14771,6 +14794,8 @@ with pkgs;
     autoAwaySupport = config.profanity.autoAwaySupport or true;
   };
 
+  psi = kde4.callPackage ../applications/networking/instant-messengers/psi { };
+
   psol = callPackage ../development/libraries/psol/default.nix { };
 
   pstree = callPackage ../applications/misc/pstree { };
@@ -15981,6 +16006,8 @@ with pkgs;
 
   zam-plugins = callPackage ../applications/audio/zam-plugins { };
 
+  zanshin = kde4.callPackage ../applications/office/zanshin { };
+
   zathura = callPackage ../applications/misc/zathura {
     useMupdf = config.zathura.useMupdf or true;
   };
@@ -16678,45 +16705,11 @@ with pkgs;
       });
 
       self = lib.makeScope deps.newScope (self: with self;
-        (deps.callPackage ../desktops/kde-4.14 {
+        deps.callPackage ../desktops/kde-4.14 {
           callPackageOrig = pkgs.callPackage;
           inherit (self) callPackage;
-        }) // {
-
-        libcanberra = libcanberra_kde;
-
-        amarok = callPackage ../applications/audio/amarok {
-          ffmpeg = ffmpeg_2;
-        };
-
-        calligra = callPackage ../applications/office/calligra {
-          vc = vc_0_7;
-          oxygen_icons = kde5.oxygen-icons5;
-        };
-
-        k3b-original = lowPrio (callPackage ../applications/misc/k3b { });
-
-        k3b = callPackage ../applications/misc/k3b/wrapper.nix { };
-
-        kadu = callPackage ../applications/networking/instant-messengers/kadu { };
-
-        kgraphviewer = callPackage ../applications/graphics/kgraphviewer { };
-
-        kmplayer = callPackage ../applications/video/kmplayer { };
-
-        ktikz = callPackage ../applications/graphics/ktikz { };
-
-        krusader = callPackage ../applications/misc/krusader { };
-
-        massif-visualizer = callPackage ../development/tools/analysis/massif-visualizer { };
-        psi = callPackage ../applications/networking/instant-messengers/psi { };
-
-        telepathy = callPackage ../applications/networking/instant-messengers/telepathy/kde {};
-
-        zanshin = callPackage ../applications/office/zanshin { };
-
-      });
-
+        }
+      );
     in recurseIntoAttrs self;
 
   lumina = callPackage ../desktops/lumina { };
