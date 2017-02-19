From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/50] kde4: Use lib.makeScope
Date: Sun, 19 Feb 2017 00:46:29 +0000
Message-ID: <22977.patch.68baf639a196@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977/commits/68baf639a1967693df57c8239ead77e9036b2dcf
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 255 +++++++++++++++-----------------
 1 file changed, 120 insertions(+), 135 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1224593a2abb..fe22c848ab18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16674,212 +16674,197 @@ with pkgs;
 
   kakasi = callPackage ../tools/text/kakasi { };
 
-  kde4 = recurseIntoAttrs pkgs.kde414;
-
-  kde414 =
-    kdePackagesFor
-      {
+  kde4 =
+    let
+      deps = lib.makeScope newScope (self: {
         libusb = libusb1;
         python2Packages = python2Packages;
         inherit (python2Packages) python;
-        libcanberra = libcanberra_kde;
-        boost = boost155;
         kdelibs = kde5.kdelibs;
-        subversionClient = pkgs.subversion18.override {
+        boost = boost155;
+        subversionClient = subversion18.override {
           bdbSupport = false;
           perlBindings = true;
           pythonBindings = true;
         };
         ruby = ruby_2_2; # see https://github.com/NixOS/nixpkgs/pull/12610#issuecomment-188666473
         ffmpeg = ffmpeg_2; # ffmpegthumb doesn't build otherwise
-      }
-      ../desktops/kde-4.14;
+      });
 
+      self = lib.makeScope deps.newScope (self: with self;
+        (deps.callPackage ../desktops/kde-4.14 {
+          callPackageOrig = pkgs.callPackage;
+          inherit (self) callPackage;
+        }) // {
 
-  kdePackagesFor = extra: dir:
-    let
-      # list of extra packages not included in KDE
-      # the real work in this function is done below this list
-      extraPackages = callPackage:
-        rec {
-          amarok = callPackage ../applications/audio/amarok {
-            ffmpeg = ffmpeg_2;
-          };
+        libcanberra = libcanberra_kde;
 
-          bangarang = callPackage ../applications/video/bangarang { };
+        amarok = callPackage ../applications/audio/amarok {
+          ffmpeg = ffmpeg_2;
+        };
 
-          basket = callPackage ../applications/office/basket { };
+        bangarang = callPackage ../applications/video/bangarang { };
 
-          bluedevil = callPackage ../tools/bluetooth/bluedevil { };
+        basket = callPackage ../applications/office/basket { };
 
-          calligra = callPackage ../applications/office/calligra {
-            vc = vc_0_7;
-          };
+        bluedevil = callPackage ../tools/bluetooth/bluedevil { };
+
+        calligra = callPackage ../applications/office/calligra {
+          vc = vc_0_7;
+        };
 
-          choqok = callPackage ../applications/networking/instant-messengers/choqok { };
+        choqok = callPackage ../applications/networking/instant-messengers/choqok { };
 
-          colord-kde = callPackage ../tools/misc/colord-kde { };
+        colord-kde = callPackage ../tools/misc/colord-kde { };
 
-          digikam = callPackage ../applications/graphics/digikam { };
+        digikam = callPackage ../applications/graphics/digikam { };
 
-          eventlist = callPackage ../applications/office/eventlist {};
+        eventlist = callPackage ../applications/office/eventlist {};
 
-          k3b-original = lowPrio (callPackage ../applications/misc/k3b { });
+        k3b-original = lowPrio (callPackage ../applications/misc/k3b { });
 
-          k3b = callPackage ../applications/misc/k3b/wrapper.nix { };
+        k3b = callPackage ../applications/misc/k3b/wrapper.nix { };
 
-          kadu = callPackage ../applications/networking/instant-messengers/kadu { };
+        kadu = callPackage ../applications/networking/instant-messengers/kadu { };
 
-          kbibtex = callPackage ../applications/office/kbibtex { };
+        kbibtex = callPackage ../applications/office/kbibtex { };
 
-          kde_gtk_config = callPackage ../tools/misc/kde-gtk-config { };
+        kde_gtk_config = callPackage ../tools/misc/kde-gtk-config { };
 
-          kde_wacomtablet = callPackage ../applications/misc/kde-wacomtablet { };
+        kde_wacomtablet = callPackage ../applications/misc/kde-wacomtablet { };
 
-          kdeconnect = callPackage ../applications/misc/kdeconnect/0.7.nix { };
+        kdeconnect = callPackage ../applications/misc/kdeconnect/0.7.nix { };
 
-          kdenlive = callPackage ../applications/video/kdenlive { mlt = mlt-qt4; };
+        kdenlive = callPackage ../applications/video/kdenlive { mlt = mlt-qt4; };
 
-          kdesvn = callPackage ../applications/version-management/kdesvn { };
+        kdesvn = callPackage ../applications/version-management/kdesvn { };
 
-          kdevelop = callPackage ../applications/editors/kdevelop { };
+        kdevelop = callPackage ../applications/editors/kdevelop { };
 
-          kdevplatform = callPackage ../development/libraries/kdevplatform {
-            boost = boost155;
-          };
+        kdevplatform = callPackage ../development/libraries/kdevplatform {
+          boost = boost155;
+        };
 
-          kdiff3 = callPackage ../tools/text/kdiff3 { };
+        kdiff3 = callPackage ../tools/text/kdiff3 { };
 
-          kgraphviewer = callPackage ../applications/graphics/kgraphviewer { };
+        kgraphviewer = callPackage ../applications/graphics/kgraphviewer { };
 
-          kile = callPackage ../applications/editors/kile { };
+        kile = callPackage ../applications/editors/kile { };
 
-          kmplayer = callPackage ../applications/video/kmplayer { };
+        kmplayer = callPackage ../applications/video/kmplayer { };
 
-          kmymoney = callPackage ../applications/office/kmymoney { };
+        kmymoney = callPackage ../applications/office/kmymoney { };
 
-          kipi_plugins = callPackage ../applications/graphics/kipi-plugins { };
+        kipi_plugins = callPackage ../applications/graphics/kipi-plugins { };
 
-          konversation = callPackage ../applications/networking/irc/konversation { };
+        konversation = callPackage ../applications/networking/irc/konversation { };
 
-          kvirc = callPackage ../applications/networking/irc/kvirc { };
+        ktikz = callPackage ../applications/graphics/ktikz { };
 
-          krename = callPackage ../applications/misc/krename/kde4.nix {
-            taglib = taglib_1_9;
-          };
+        kvirc = callPackage ../applications/networking/irc/kvirc { };
 
-          krusader = callPackage ../applications/misc/krusader { };
+        krename = callPackage ../applications/misc/krename/kde4.nix {
+          taglib = taglib_1_9;
+        };
 
-          ksshaskpass = callPackage ../tools/security/ksshaskpass {};
+        krusader = callPackage ../applications/misc/krusader { };
 
-          ktorrent = callPackage ../applications/networking/p2p/ktorrent { };
+        ksshaskpass = callPackage ../tools/security/ksshaskpass {};
 
-          kuickshow = callPackage ../applications/graphics/kuickshow { };
+        ktorrent = callPackage ../applications/networking/p2p/ktorrent { };
 
-          libalkimia = callPackage ../development/libraries/libalkimia { };
+        kuickshow = callPackage ../applications/graphics/kuickshow { };
 
-          libktorrent = callPackage ../development/libraries/libktorrent {
-            boost = boost155;
-          };
+        libalkimia = callPackage ../development/libraries/libalkimia { };
 
-          libkvkontakte = callPackage ../development/libraries/libkvkontakte { };
+        libktorrent = callPackage ../development/libraries/libktorrent {
+          boost = boost155;
+        };
 
-          liblikeback = callPackage ../development/libraries/liblikeback { };
+        libkvkontakte = callPackage ../development/libraries/libkvkontakte { };
 
-          libmm-qt = callPackage ../development/libraries/libmm-qt { };
+        liblikeback = callPackage ../development/libraries/liblikeback { };
 
-          libnm-qt = callPackage ../development/libraries/libnm-qt { };
+        libmm-qt = callPackage ../development/libraries/libmm-qt { };
 
-          massif-visualizer = callPackage ../development/tools/analysis/massif-visualizer { };
+        libnm-qt = callPackage ../development/libraries/libnm-qt { };
 
-          partitionManager = callPackage ../tools/misc/partition-manager { };
+        massif-visualizer = callPackage ../development/tools/analysis/massif-visualizer { };
 
-          plasma-nm = callPackage ../tools/networking/plasma-nm { };
+        partitionManager = callPackage ../tools/misc/partition-manager { };
 
-          polkit_kde_agent = callPackage ../tools/security/polkit-kde-agent { };
+        plasma-nm = callPackage ../tools/networking/plasma-nm { };
 
-          qtcurve = callPackage ../misc/themes/qtcurve { };
+        polkit_kde_agent = callPackage ../tools/security/polkit-kde-agent { };
 
-          quassel = callPackage ../applications/networking/irc/quassel rec {
-            monolithic = true;
-            daemon = false;
-            client = false;
-            withKDE = stdenv.isLinux;
-            qt = if withKDE then qt4 else qt5; # KDE supported quassel cannot build with qt5 yet (maybe in 0.12.0)
-            dconf = gnome3.dconf;
-          };
+        psi = callPackage ../applications/networking/instant-messengers/psi { };
 
-          quasselWithoutKDE = (quassel.override {
-            monolithic = true;
-            daemon = false;
-            client = false;
-            withKDE = false;
-            #qt = qt5;
-            tag = "-without-kde";
-          });
+        qtcurve = callPackage ../misc/themes/qtcurve { };
 
-          quasselDaemon = (quassel.override {
-            monolithic = false;
-            daemon = true;
-            client = false;
-            withKDE = false;
-            #qt = qt5;
-            tag = "-daemon";
-          });
+        quassel = callPackage ../applications/networking/irc/quassel rec {
+          monolithic = true;
+          daemon = false;
+          client = false;
+          withKDE = stdenv.isLinux;
+          qt = if withKDE then qt4 else qt5; # KDE supported quassel cannot build with qt5 yet (maybe in 0.12.0)
+          dconf = gnome3.dconf;
+        };
 
-          quasselClient = (quassel.override {
-            monolithic = false;
-            daemon = false;
-            client = true;
-            tag = "-client";
-          });
+        quasselWithoutKDE = (quassel.override {
+          monolithic = true;
+          daemon = false;
+          client = false;
+          withKDE = false;
+          #qt = qt5;
+          tag = "-without-kde";
+        });
 
-          quasselClientWithoutKDE = (quasselClient.override {
-            monolithic = false;
-            daemon = false;
-            client = true;
-            withKDE = false;
-            #qt = qt5;
-            tag = "-client-without-kde";
-          });
+        quasselDaemon = (quassel.override {
+          monolithic = false;
+          daemon = true;
+          client = false;
+          withKDE = false;
+          #qt = qt5;
+          tag = "-daemon";
+        });
 
-          rekonq-unwrapped = callPackage ../applications/networking/browsers/rekonq { };
-          rekonq = wrapFirefox rekonq-unwrapped { };
+        quasselClient = (quassel.override {
+          monolithic = false;
+          daemon = false;
+          client = true;
+          tag = "-client";
+        });
 
-          kwebkitpart = callPackage ../applications/networking/browsers/kwebkitpart { };
+        quasselClientWithoutKDE = (quasselClient.override {
+          monolithic = false;
+          daemon = false;
+          client = true;
+          withKDE = false;
+          #qt = qt5;
+          tag = "-client-without-kde";
+        });
 
-          rsibreak = callPackage ../applications/misc/rsibreak { };
+        rekonq-unwrapped = callPackage ../applications/networking/browsers/rekonq { };
+        rekonq = wrapFirefox rekonq-unwrapped { };
 
-          semnotes = callPackage ../applications/misc/semnotes { };
+        kwebkitpart = callPackage ../applications/networking/browsers/kwebkitpart { };
 
-          skrooge = callPackage ../applications/office/skrooge { };
+        rsibreak = callPackage ../applications/misc/rsibreak { };
 
-          telepathy = callPackage ../applications/networking/instant-messengers/telepathy/kde {};
+        semnotes = callPackage ../applications/misc/semnotes { };
 
-          yakuake = callPackage ../applications/misc/yakuake { };
+        skrooge = callPackage ../applications/office/skrooge { };
 
-          zanshin = callPackage ../applications/office/zanshin { };
+        telepathy = callPackage ../applications/networking/instant-messengers/telepathy/kde {};
 
-          kwooty = callPackage ../applications/networking/newsreaders/kwooty { };
-        };
+        yakuake = callPackage ../applications/misc/yakuake { };
 
-      callPackageOrig = newScope extra;
-
-      makePackages = extra:
-        let
-          callPackage = newScope (extra // self);
-          kde4 = callPackageOrig dir { inherit callPackage callPackageOrig; };
-          self =
-            kde4
-            // extraPackages callPackage
-            // {
-              inherit kde4;
-              wrapper = callPackage ../build-support/kdewrapper {};
-              recurseForRelease = true;
-            };
-        in self;
+        zanshin = callPackage ../applications/office/zanshin { };
+
+        kwooty = callPackage ../applications/networking/newsreaders/kwooty { };
+      });
 
-    in makeOverridable makePackages extra;
+    in recurseIntoAttrs self;
 
   lumina = callPackage ../desktops/lumina { };
 
