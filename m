From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] Fixes requested in the review
Date: Fri, 18 Nov 2016 14:37:34 +0000
Message-ID: <20531.patch.5f07f062eeb4@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/5f07f062eeb4c61365f1065eb6807d5435edd7aa
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications/akonadi-calendar.nix   |   2 +-
 .../kde-5/applications/akonadi-contacts.nix   |   6 +-
 .../kde-5/applications/akonadi-mime.nix       |   2 +-
 .../kde-5/applications/akonadi-notes.nix      |   2 +-
 .../kde-5/applications/akonadi-search.nix     |   2 +-
 pkgs/desktops/kde-5/applications/akonadi.nix  |  66 ++++---
 .../kde-5/applications/calendarsupport.nix    |   2 +-
 .../kde-5/applications/eventviews.nix         |   2 +-
 .../kde-5/applications/incidenceeditor.nix    |   2 +-
 .../desktops/kde-5/applications/kalarmcal.nix |   2 +-
 .../kde-5/applications/kdepim-apps-libs.nix   |   6 +-
 .../kde-5/applications/kdepim-runtime.nix     |   6 +-
 pkgs/desktops/kde-5/applications/kdepim.nix   | 177 ++++++++++--------
 .../kde-5/applications/kdepimlibs.nix         |   2 +-
 .../kde-5/applications/kmailtransport.nix     |   2 +-
 .../kde-5/applications/libgravatar.nix        |   2 +-
 .../desktops/kde-5/applications/libkdepim.nix |   2 +-
 .../desktops/kde-5/applications/libksieve.nix |   6 +-
 .../kde-5/applications/mailcommon.nix         |   6 +-
 .../kde-5/applications/mailimporter.nix       |   2 +-
 .../kde-5/applications/messagelib.nix         |   9 +-
 .../desktops/kde-5/applications/pimcommon.nix |   6 +-
 22 files changed, 169 insertions(+), 145 deletions(-)

diff --git a/pkgs/desktops/kde-5/applications/akonadi-calendar.nix b/pkgs/desktops/kde-5/applications/akonadi-calendar.nix
index 58b8a6efcc85..d656960ca24a 100644
--- a/pkgs/desktops/kde-5/applications/akonadi-calendar.nix
+++ b/pkgs/desktops/kde-5/applications/akonadi-calendar.nix
@@ -31,7 +31,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-contacts
     akonadi-mime
     boost
diff --git a/pkgs/desktops/kde-5/applications/akonadi-contacts.nix b/pkgs/desktops/kde-5/applications/akonadi-contacts.nix
index c0869c763670..8829e5355749 100644
--- a/pkgs/desktops/kde-5/applications/akonadi-contacts.nix
+++ b/pkgs/desktops/kde-5/applications/akonadi-contacts.nix
@@ -12,7 +12,7 @@
 , kmime
 , lib
 , libical
-, qt5
+, qtwebengine
 }:
 
 kdeApp {
@@ -25,7 +25,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-mime
     boost
     grantlee
@@ -36,6 +36,6 @@ kdeApp {
     kio
     kmime
     libical
-    qt5.qtwebengine
+    qtwebengine
   ];
 }
diff --git a/pkgs/desktops/kde-5/applications/akonadi-mime.nix b/pkgs/desktops/kde-5/applications/akonadi-mime.nix
index 024091c696b8..9b180170cd90 100644
--- a/pkgs/desktops/kde-5/applications/akonadi-mime.nix
+++ b/pkgs/desktops/kde-5/applications/akonadi-mime.nix
@@ -19,7 +19,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     boost
     kdbusaddons
     kio
diff --git a/pkgs/desktops/kde-5/applications/akonadi-notes.nix b/pkgs/desktops/kde-5/applications/akonadi-notes.nix
index 06dac847d13a..3ec2cb9fd0ee 100644
--- a/pkgs/desktops/kde-5/applications/akonadi-notes.nix
+++ b/pkgs/desktops/kde-5/applications/akonadi-notes.nix
@@ -20,7 +20,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     boost
     kcompletion
     ki18n
diff --git a/pkgs/desktops/kde-5/applications/akonadi-search.nix b/pkgs/desktops/kde-5/applications/akonadi-search.nix
index 23e286de5088..a1ffe6d107f7 100644
--- a/pkgs/desktops/kde-5/applications/akonadi-search.nix
+++ b/pkgs/desktops/kde-5/applications/akonadi-search.nix
@@ -29,7 +29,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-mime
     boost
     kcalcore
diff --git a/pkgs/desktops/kde-5/applications/akonadi.nix b/pkgs/desktops/kde-5/applications/akonadi.nix
index d525e0110e71..b7785a15e50d 100644
--- a/pkgs/desktops/kde-5/applications/akonadi.nix
+++ b/pkgs/desktops/kde-5/applications/akonadi.nix
@@ -1,44 +1,48 @@
 { boost
 , ecm
 , kdeApp
+, kdeWrapper
 , kdesignerplugin
 , kitemmodels
 , lib
-, makeQtWrapper
 , mariadb
 , postgresql
 , shared_mime_info
 }:
 
-kdeApp {
-  name = "akonadi";
-  meta = {
-    description = "KDE PIM Storage Service";
-    license = with lib.licenses; [ gpl2 ];
-    homepage = http://pim.kde.org/akonadi;
-    maintainers = with lib.maintainers; [ vandenoever ];
-  };
-  nativeBuildInputs = [
-    ecm
-    makeQtWrapper
+let
+  unwrapped =
+    kdeApp {
+      name = "akonadi";
+      meta = {
+        description = "KDE PIM Storage Service";
+        license = with lib.licenses; [ gpl2 ];
+        homepage = http://pim.kde.org/akonadi;
+        maintainers = with lib.maintainers; [ vandenoever ];
+      };
+      nativeBuildInputs = [
+        ecm
+      ];
+      buildInputs = [
+        boost
+        kdesignerplugin
+        kitemmodels
+      ];
+      propagatedBuildInputs = [
+        mariadb
+        postgresql
+      ];
+    };
+in
+kdeWrapper unwrapped
+{
+  targets = [
+    "bin/akonadi_agent_launcher"
+    "bin/akonadi_agent_server"
+    "bin/akonadi_control"
+    "bin/akonadi_rds"
+    "bin/akonadictl"
+    "bin/akonadiserver"
+    "bin/asapcat"
   ];
-  buildInputs = [
-    boost
-    kdesignerplugin
-    kitemmodels
-  ];
-  propagatedBuildInputs = [
-    mariadb
-    postgresql
-  ];
-
-  postInstall = ''
-    wrapQtProgram "$out/bin/akonadi_agent_launcher"
-    wrapQtProgram "$out/bin/akonadi_agent_server"
-    wrapQtProgram "$out/bin/akonadi_control"
-    wrapQtProgram "$out/bin/akonadi_rds"
-    wrapQtProgram "$out/bin/akonadictl"
-    wrapQtProgram "$out/bin/akonadiserver"
-    wrapQtProgram "$out/bin/asapcat"
-  '';
 }
diff --git a/pkgs/desktops/kde-5/applications/calendarsupport.nix b/pkgs/desktops/kde-5/applications/calendarsupport.nix
index 59d3b00f87be..2a92e68dab69 100644
--- a/pkgs/desktops/kde-5/applications/calendarsupport.nix
+++ b/pkgs/desktops/kde-5/applications/calendarsupport.nix
@@ -38,7 +38,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-calendar
     akonadi-contacts
     akonadi-mime
diff --git a/pkgs/desktops/kde-5/applications/eventviews.nix b/pkgs/desktops/kde-5/applications/eventviews.nix
index 9dde3e09c3ba..cb6fe69352b2 100644
--- a/pkgs/desktops/kde-5/applications/eventviews.nix
+++ b/pkgs/desktops/kde-5/applications/eventviews.nix
@@ -35,7 +35,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-calendar
     akonadi-contacts
     boost
diff --git a/pkgs/desktops/kde-5/applications/incidenceeditor.nix b/pkgs/desktops/kde-5/applications/incidenceeditor.nix
index e04b7e261864..a156cb255a63 100644
--- a/pkgs/desktops/kde-5/applications/incidenceeditor.nix
+++ b/pkgs/desktops/kde-5/applications/incidenceeditor.nix
@@ -42,7 +42,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-calendar
     akonadi-contacts
     akonadi-mime
diff --git a/pkgs/desktops/kde-5/applications/kalarmcal.nix b/pkgs/desktops/kde-5/applications/kalarmcal.nix
index d285ce5372d3..9146fe48d853 100644
--- a/pkgs/desktops/kde-5/applications/kalarmcal.nix
+++ b/pkgs/desktops/kde-5/applications/kalarmcal.nix
@@ -23,7 +23,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     boost
     kcalcore
     kdelibs4support
diff --git a/pkgs/desktops/kde-5/applications/kdepim-apps-libs.nix b/pkgs/desktops/kde-5/applications/kdepim-apps-libs.nix
index e38676c86c3f..4de1fb6b690e 100644
--- a/pkgs/desktops/kde-5/applications/kdepim-apps-libs.nix
+++ b/pkgs/desktops/kde-5/applications/kdepim-apps-libs.nix
@@ -23,7 +23,7 @@
 , libical
 , libkleo
 , pimcommon
-, qt5
+, qtwebengine
 , solid
 }:
 
@@ -37,7 +37,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-contacts
     boost
     cyrus_sasl
@@ -59,7 +59,7 @@ kdeApp {
     libical
     libkleo
     pimcommon
-    qt5.qtwebengine
+    qtwebengine
     solid
   ];
 }
diff --git a/pkgs/desktops/kde-5/applications/kdepim-runtime.nix b/pkgs/desktops/kde-5/applications/kdepim-runtime.nix
index 512b422172e0..b8bc06eba21d 100644
--- a/pkgs/desktops/kde-5/applications/kdepim-runtime.nix
+++ b/pkgs/desktops/kde-5/applications/kdepim-runtime.nix
@@ -21,7 +21,7 @@
 , kross
 , lib
 , libical
-, qt5
+, qtwebengine
 , shared_mime_info
 , syndication
 }:
@@ -36,7 +36,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-calendar
     boost
     cyrus_sasl
@@ -56,7 +56,7 @@ kdeApp {
     kpimtextedit
     kross
     libical
-    qt5.qtwebengine
+    qtwebengine
     shared_mime_info
     syndication
   ];
diff --git a/pkgs/desktops/kde-5/applications/kdepim.nix b/pkgs/desktops/kde-5/applications/kdepim.nix
index b201c51493fa..cbbc1f9e1fad 100644
--- a/pkgs/desktops/kde-5/applications/kdepim.nix
+++ b/pkgs/desktops/kde-5/applications/kdepim.nix
@@ -20,6 +20,7 @@
 , kcmutils
 , kcontacts
 , kdeApp
+, kdeWrapper
 , kdelibs4support
 , kdepim-apps-libs
 , kdepim-runtime
@@ -52,87 +53,105 @@
 , messagelib
 , openldap
 , pimcommon
-, qt5
+, qtwebengine
+, qtx11extras
 , syndication
 }:
 
-kdeApp {
-  name = "kdepim";
-  meta = {
-    description = "KDE PIM tools";
-    longDescription = ''
-      Contains various personal information management tools for KDE, such as an organizer.
-    '';
-    license = with lib.licenses; [ gpl2 ];
-    homepage = http://pim.kde.org;
-    maintainers = with lib.maintainers; [ vandenoever ];
-  };
-  nativeBuildInputs = [
-    ecm
+let
+  unwrapped =
+    kdeApp {
+      name = "kdepim";
+      meta = {
+        description = "KDE PIM tools";
+        longDescription = ''
+          Contains various personal information management tools for KDE, such as an organizer.
+        '';
+        license = with lib.licenses; [ gpl2 ];
+        homepage = http://pim.kde.org;
+        maintainers = with lib.maintainers; [ vandenoever ];
+      };
+      nativeBuildInputs = [
+        ecm
+      ];
+      buildInputs = [
+        akonadi.unwrapped
+        akonadi-calendar
+        akonadi-contacts
+        akonadi-mime
+        akonadi-notes
+        akonadi-search
+        boost
+        calendarsupport
+        cyrus_sasl
+        eventviews
+        gpgmepp
+        grantlee
+        grantleetheme
+        incidenceeditor
+        kalarmcal
+        kblog
+        kcalcore
+        kcalutils
+        kcmutils
+        kcontacts
+        kdelibs4support
+        kdepim-apps-libs
+        kdgantt2
+        kdnssd
+        kdoctools
+        kholidays
+        kidentitymanagement
+        kimap
+        kldap
+        kmailtransport
+        kmbox
+        kmime
+        knewstuff
+        knotifyconfig
+        kontactinterface
+        kpimtextedit
+        kross
+        ktexteditor
+        ktnef
+        kxmlrpcclient
+        libgravatar
+        libical
+        libkdepim
+        libkleo
+        libksieve
+        mailcommon
+        mailimporter
+        messagelib
+        openldap
+        pimcommon
+        qtwebengine
+        qtx11extras
+        syndication
+      ];
+      enableParallelBuilding = true;
+      propagatedUserEnvPkgs = [ akonadi kdepim-runtime ];
+      postInstall = ''
+        ln -s ${qtwebengine}/libexec/QtWebEngineProcess $out/bin
+        ln -s ${qtwebengine}/resources/icudtl.dat $out/bin
+        ln -s ${qtwebengine}/resources/qtwebengine_resources.pak $out/bin
+        ln -s ${qtwebengine}/resources/qtwebengine_resources_100p.pak $out/bin
+        ln -s ${qtwebengine}/resources/qtwebengine_resources_200p.pak $out/bin
+        ln -s ${qtwebengine}/translations/qtwebengine_locales $out/bin
+      '';
+    };
+in
+kdeWrapper unwrapped
+{
+  targets = [
+    "bin/akregator"
+    "bin/blogilo"
+    "bin/kaddressbook"
+    "bin/kalarm"
+    "bin/kmail"
+    "bin/knotes"
+    "bin/kontact"
+    "bin/korganizer"
+    "bin/sieveeditor"
   ];
-  buildInputs = [
-    akonadi
-    akonadi-calendar
-    akonadi-contacts
-    akonadi-mime
-    akonadi-notes
-    akonadi-search
-    boost
-    calendarsupport
-    cyrus_sasl
-    eventviews
-    gpgmepp
-    grantlee
-    grantleetheme
-    incidenceeditor
-    kalarmcal
-    kblog
-    kcalcore
-    kcalutils
-    kcmutils
-    kcontacts
-    kdelibs4support
-    kdepim-apps-libs
-    kdgantt2
-    kdnssd
-    kdoctools
-    kholidays
-    kidentitymanagement
-    kimap
-    kldap
-    kmailtransport
-    kmbox
-    kmime
-    knewstuff
-    knotifyconfig
-    kontactinterface
-    kpimtextedit
-    kross
-    ktexteditor
-    ktnef
-    kxmlrpcclient
-    libgravatar
-    libical
-    libkdepim
-    libkleo
-    libksieve
-    mailcommon
-    mailimporter
-    messagelib
-    openldap
-    pimcommon
-    qt5.qtwebengine
-    qt5.qtx11extras
-    syndication
-  ];
-  enableParallelBuilding = true;
-  propagatedUserEnvPkgs = [ akonadi kdepim-runtime qt5.qtwebengine ];
-  postInstall = ''
-    ln -s ${qt5.qtwebengine}/libexec/QtWebEngineProcess $out/bin
-    ln -s ${qt5.qtwebengine}/resources/icudtl.dat $out/bin
-    ln -s ${qt5.qtwebengine}/resources/qtwebengine_resources.pak $out/bin
-    ln -s ${qt5.qtwebengine}/resources/qtwebengine_resources_100p.pak $out/bin
-    ln -s ${qt5.qtwebengine}/resources/qtwebengine_resources_200p.pak $out/bin
-    ln -s ${qt5.qtwebengine}/translations/qtwebengine_locales $out/bin
-  '';
 }
diff --git a/pkgs/desktops/kde-5/applications/kdepimlibs.nix b/pkgs/desktops/kde-5/applications/kdepimlibs.nix
index c1065c30dc06..98291971133d 100644
--- a/pkgs/desktops/kde-5/applications/kdepimlibs.nix
+++ b/pkgs/desktops/kde-5/applications/kdepimlibs.nix
@@ -29,7 +29,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     boost
     cyrus_sasl
     grantlee
diff --git a/pkgs/desktops/kde-5/applications/kmailtransport.nix b/pkgs/desktops/kde-5/applications/kmailtransport.nix
index 8cc733594b90..057cb5c8f9b2 100644
--- a/pkgs/desktops/kde-5/applications/kmailtransport.nix
+++ b/pkgs/desktops/kde-5/applications/kmailtransport.nix
@@ -22,7 +22,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-mime
     boost
     cyrus_sasl
diff --git a/pkgs/desktops/kde-5/applications/libgravatar.nix b/pkgs/desktops/kde-5/applications/libgravatar.nix
index fd8fed5fbbf1..fb0156006c3b 100644
--- a/pkgs/desktops/kde-5/applications/libgravatar.nix
+++ b/pkgs/desktops/kde-5/applications/libgravatar.nix
@@ -33,7 +33,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-contacts
     boost
     cyrus_sasl
diff --git a/pkgs/desktops/kde-5/applications/libkdepim.nix b/pkgs/desktops/kde-5/applications/libkdepim.nix
index 3814be064244..6f1afe3bff18 100644
--- a/pkgs/desktops/kde-5/applications/libkdepim.nix
+++ b/pkgs/desktops/kde-5/applications/libkdepim.nix
@@ -34,7 +34,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-mime
     akonadi-contacts
     akonadi-search
diff --git a/pkgs/desktops/kde-5/applications/libksieve.nix b/pkgs/desktops/kde-5/applications/libksieve.nix
index 6b058b2e066b..03b402dbda08 100644
--- a/pkgs/desktops/kde-5/applications/libksieve.nix
+++ b/pkgs/desktops/kde-5/applications/libksieve.nix
@@ -26,7 +26,7 @@
 , libical
 , libkdepim
 , pimcommon
-, qt5
+, qtwebengine
 , solid
 }:
 
@@ -40,7 +40,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-contacts
     akonadi-mime
     boost
@@ -65,7 +65,7 @@ kdeApp {
     libical
     libkdepim
     pimcommon
-    qt5.qtwebengine
+    qtwebengine
     solid
   ];
 }
diff --git a/pkgs/desktops/kde-5/applications/mailcommon.nix b/pkgs/desktops/kde-5/applications/mailcommon.nix
index 20bab7df1593..c4f6dfd6ffd7 100644
--- a/pkgs/desktops/kde-5/applications/mailcommon.nix
+++ b/pkgs/desktops/kde-5/applications/mailcommon.nix
@@ -29,7 +29,7 @@
 , messagelib
 , openldap
 , pimcommon
-, qt5
+, qtwebengine
 , solid
 }:
 
@@ -43,7 +43,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-contacts
     akonadi-mime
     boost
@@ -71,7 +71,7 @@ kdeApp {
     messagelib
     openldap
     pimcommon
-    qt5.qtwebengine
+    qtwebengine
     solid
   ];
 }
diff --git a/pkgs/desktops/kde-5/applications/mailimporter.nix b/pkgs/desktops/kde-5/applications/mailimporter.nix
index e18754a69e16..3f2a42bbbfb4 100644
--- a/pkgs/desktops/kde-5/applications/mailimporter.nix
+++ b/pkgs/desktops/kde-5/applications/mailimporter.nix
@@ -34,7 +34,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-contacts
     akonadi-mime
     boost
diff --git a/pkgs/desktops/kde-5/applications/messagelib.nix b/pkgs/desktops/kde-5/applications/messagelib.nix
index bd63e4724327..a234acac2380 100644
--- a/pkgs/desktops/kde-5/applications/messagelib.nix
+++ b/pkgs/desktops/kde-5/applications/messagelib.nix
@@ -35,7 +35,8 @@
 , libkleo
 , openldap
 , pimcommon
-, qt5
+, qtwebengine
+, qtwebkit
 , solid
 }:
 
@@ -49,7 +50,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-contacts
     akonadi-mime
     akonadi-notes
@@ -83,8 +84,8 @@ kdeApp {
     libkleo
     openldap
     pimcommon
-    qt5.qtwebengine
-    qt5.qtwebkit
+    qtwebengine
+    qtwebkit
     solid
   ];
 }
diff --git a/pkgs/desktops/kde-5/applications/pimcommon.nix b/pkgs/desktops/kde-5/applications/pimcommon.nix
index 1685acfe7cba..11b1fb33e1ea 100644
--- a/pkgs/desktops/kde-5/applications/pimcommon.nix
+++ b/pkgs/desktops/kde-5/applications/pimcommon.nix
@@ -22,7 +22,7 @@
 , lib
 , libical
 , libkdepim
-, qt5
+, qtwebengine
 , solid
 }:
 
@@ -36,7 +36,7 @@ kdeApp {
     ecm
   ];
   buildInputs = [
-    akonadi
+    akonadi.unwrapped
     akonadi-mime
     akonadi-contacts
     boost
@@ -57,7 +57,7 @@ kdeApp {
     kxmlgui
     libical
     libkdepim
-    qt5.qtwebengine
+    qtwebengine
     solid
   ];
 }
