From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] kde5.kdepim: init at 5.3.3
Date: Fri, 18 Nov 2016 14:37:32 +0000
Message-ID: <20531.patch.63f20f79fa21@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/63f20f79fa21c65c46699e65fb0b6c0f1897e56a
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/applications/akonadi-calendar.nix   |  53 +++++++
 .../kde-5/applications/akonadi-contacts.nix   |  41 ++++++
 .../kde-5/applications/akonadi-mime.nix       |  29 ++++
 .../kde-5/applications/akonadi-notes.nix      |  31 +++++
 .../kde-5/applications/akonadi-search.nix     |  49 +++++++
 .../kde-5/applications/calendarsupport.nix    |  67 +++++++++
 pkgs/desktops/kde-5/applications/default.nix  |  20 +++
 .../kde-5/applications/eventviews.nix         |  63 +++++++++
 .../kde-5/applications/grantleetheme.nix      |   4 +-
 .../kde-5/applications/incidenceeditor.nix    |  75 ++++++++++
 .../desktops/kde-5/applications/kalarmcal.nix |   4 +-
 .../desktops/kde-5/applications/kcalutils.nix |   4 +-
 pkgs/desktops/kde-5/applications/kdenlive.nix |   4 +-
 .../kde-5/applications/kdepim-apps-libs.nix   |  65 +++++++++
 .../kde-5/applications/kdepim-runtime.nix     |  63 +++++++++
 pkgs/desktops/kde-5/applications/kdepim.nix   | 129 ++++++++++++++++++
 .../kde-5/applications/kdepimlibs.nix         |  49 +++++++
 .../applications/kidentitymanagement.nix      |   4 +-
 .../kde-5/applications/kmailtransport.nix     |  35 +++++
 .../kde-5/applications/kpimtextedit.nix       |   4 +-
 .../kde-5/applications/libgravatar.nix        |  57 ++++++++
 .../desktops/kde-5/applications/libkdepim.nix |  59 ++++++++
 .../desktops/kde-5/applications/libksieve.nix |  71 ++++++++++
 .../kde-5/applications/mailcommon.nix         |  77 +++++++++++
 .../kde-5/applications/mailimporter.nix       |  59 ++++++++
 .../kde-5/applications/messagelib.nix         |  90 ++++++++++++
 .../desktops/kde-5/applications/pimcommon.nix |  63 +++++++++
 .../libraries/kde-frameworks/default.nix      |   1 +
 .../libraries/kde-frameworks/kdewebkit.nix    |  15 ++
 29 files changed, 1273 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/desktops/kde-5/applications/akonadi-calendar.nix
 create mode 100644 pkgs/desktops/kde-5/applications/akonadi-contacts.nix
 create mode 100644 pkgs/desktops/kde-5/applications/akonadi-mime.nix
 create mode 100644 pkgs/desktops/kde-5/applications/akonadi-notes.nix
 create mode 100644 pkgs/desktops/kde-5/applications/akonadi-search.nix
 create mode 100644 pkgs/desktops/kde-5/applications/calendarsupport.nix
 create mode 100644 pkgs/desktops/kde-5/applications/eventviews.nix
 create mode 100644 pkgs/desktops/kde-5/applications/incidenceeditor.nix
 create mode 100644 pkgs/desktops/kde-5/applications/kdepim-apps-libs.nix
 create mode 100644 pkgs/desktops/kde-5/applications/kdepim-runtime.nix
 create mode 100644 pkgs/desktops/kde-5/applications/kdepim.nix
 create mode 100644 pkgs/desktops/kde-5/applications/kdepimlibs.nix
 create mode 100644 pkgs/desktops/kde-5/applications/kmailtransport.nix
 create mode 100644 pkgs/desktops/kde-5/applications/libgravatar.nix
 create mode 100644 pkgs/desktops/kde-5/applications/libkdepim.nix
 create mode 100644 pkgs/desktops/kde-5/applications/libksieve.nix
 create mode 100644 pkgs/desktops/kde-5/applications/mailcommon.nix
 create mode 100644 pkgs/desktops/kde-5/applications/mailimporter.nix
 create mode 100644 pkgs/desktops/kde-5/applications/messagelib.nix
 create mode 100644 pkgs/desktops/kde-5/applications/pimcommon.nix
 create mode 100644 pkgs/development/libraries/kde-frameworks/kdewebkit.nix

diff --git a/pkgs/desktops/kde-5/applications/akonadi-calendar.nix b/pkgs/desktops/kde-5/applications/akonadi-calendar.nix
new file mode 100644
index 000000000000..58b8a6efcc85
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/akonadi-calendar.nix
@@ -0,0 +1,53 @@
+{ akonadi
+, akonadi-contacts
+, akonadi-mime
+, boost
+, cyrus_sasl
+, ecm
+, kcalcore
+, kcalutils
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kidentitymanagement
+, kio
+, kitemmodels
+, kmailtransport
+, kmime
+, kpimtextedit
+, lib
+, libical
+, syndication
+}:
+
+kdeApp {
+  name = "akonadi-calendar";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-contacts
+    akonadi-mime
+    boost
+    cyrus_sasl
+    kcalcore
+    kcalutils
+    kcontacts
+    kdelibs4support
+    kdoctools
+    kidentitymanagement
+    kio
+    kitemmodels
+    kmailtransport
+    kmime
+    kpimtextedit
+    libical
+    syndication
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/akonadi-contacts.nix b/pkgs/desktops/kde-5/applications/akonadi-contacts.nix
new file mode 100644
index 000000000000..c0869c763670
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/akonadi-contacts.nix
@@ -0,0 +1,41 @@
+{ akonadi
+, akonadi-mime
+, boost
+, ecm
+, grantlee
+, kdeApp
+, kcalcore
+, kcontacts
+, kdelibs4support
+, kdoctools
+, kio
+, kmime
+, lib
+, libical
+, qt5
+}:
+
+kdeApp {
+  name = "akonadi-contacts";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-mime
+    boost
+    grantlee
+    kcalcore
+    kcontacts
+    kdelibs4support
+    kdoctools
+    kio
+    kmime
+    libical
+    qt5.qtwebengine
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/akonadi-mime.nix b/pkgs/desktops/kde-5/applications/akonadi-mime.nix
new file mode 100644
index 000000000000..024091c696b8
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/akonadi-mime.nix
@@ -0,0 +1,29 @@
+{ akonadi
+, boost
+, ecm
+, lib
+, kdeApp
+, kdbusaddons
+, kio
+, kitemmodels
+, kmime
+}:
+
+kdeApp {
+  name = "akonadi-mime";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    kdbusaddons
+    kio
+    kitemmodels
+    kmime
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/akonadi-notes.nix b/pkgs/desktops/kde-5/applications/akonadi-notes.nix
new file mode 100644
index 000000000000..06dac847d13a
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/akonadi-notes.nix
@@ -0,0 +1,31 @@
+{ akonadi
+, boost
+, ecm
+, lib
+, kcompletion
+, kdeApp
+, ki18n
+, kitemmodels
+, kmime
+, kxmlgui
+}:
+
+kdeApp {
+  name = "akonadi-notes";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    kcompletion
+    ki18n
+    kitemmodels
+    kmime
+    kxmlgui
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/akonadi-search.nix b/pkgs/desktops/kde-5/applications/akonadi-search.nix
new file mode 100644
index 000000000000..23e286de5088
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/akonadi-search.nix
@@ -0,0 +1,49 @@
+{ akonadi
+, akonadi-mime
+, boost
+, ecm
+, kcalcore
+, kcmutils
+, kconfig
+, kcontacts
+, kcrash
+, kdeApp
+, kdelibs4support
+, kdoctools
+, ki18n
+, kitemmodels
+, kmime
+, krunner
+, lib
+, libical
+, xapian
+}:
+
+kdeApp {
+  name = "akonadi-search";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-mime
+    boost
+    kcalcore
+    kcmutils
+    kconfig
+    kcontacts
+    kcrash
+    kdelibs4support
+    kdoctools
+    ki18n
+    kitemmodels
+    kmime
+    krunner
+    libical
+    xapian
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/calendarsupport.nix b/pkgs/desktops/kde-5/applications/calendarsupport.nix
new file mode 100644
index 000000000000..59d3b00f87be
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/calendarsupport.nix
@@ -0,0 +1,67 @@
+{ akonadi
+, akonadi-calendar
+, akonadi-contacts
+, akonadi-mime
+, boost
+, cyrus_sasl
+, ecm
+, kcalcore
+, kcalutils
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdoctools
+, kholidays
+, kidentitymanagement
+, kimap
+, kitemmodels
+, kjobwidgets
+, kmime
+, kpimtextedit
+, kservice
+, kxmlgui
+, lib
+, libical
+, pimcommon
+, solid
+}:
+
+kdeApp {
+  name = "calendarsupport";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
+    akonadi-contacts
+    akonadi-mime
+    boost
+    cyrus_sasl
+    kcalcore
+    kcalutils
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepim-apps-libs
+    kdoctools
+    kholidays
+    kidentitymanagement
+    kimap
+    kitemmodels
+    kjobwidgets
+    kmime
+    kpimtextedit
+    kservice
+    kxmlgui
+    libical
+    pimcommon
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
index 29142715c848..08908f895e7e 100644
--- a/pkgs/desktops/kde-5/applications/default.nix
+++ b/pkgs/desktops/kde-5/applications/default.nix
@@ -32,10 +32,17 @@ let
     };
 
     akonadi = callPackage ./akonadi.nix {};
+    akonadi-calendar = callPackage ./akonadi-calendar.nix {};
+    akonadi-contacts = callPackage ./akonadi-contacts.nix {};
+    akonadi-mime = callPackage ./akonadi-mime.nix {};
+    akonadi-notes = callPackage ./akonadi-notes.nix {};
+    akonadi-search = callPackage ./akonadi-search.nix {};
     ark = callPackage ./ark/default.nix {};
     baloo-widgets = callPackage ./baloo-widgets.nix {};
+    calendarsupport = callPackage ./calendarsupport.nix {};
     dolphin = callPackage ./dolphin.nix {};
     dolphin-plugins = callPackage ./dolphin-plugins.nix {};
+    eventviews = callPackage ./eventviews.nix {};
     ffmpegthumbs = callPackage ./ffmpegthumbs.nix {
       ffmpeg = pkgs.ffmpeg_2;
     };
@@ -43,6 +50,7 @@ let
     gpgmepp = callPackage ./gpgmepp.nix {};
     grantleetheme = callPackage ./grantleetheme.nix {};
     gwenview = callPackage ./gwenview.nix {};
+    incidenceeditor = callPackage ./incidenceeditor.nix {};
     kalarmcal = callPackage ./kalarmcal.nix {};
     kate = callPackage ./kate.nix {};
     kblog = callPackage ./kblog.nix {};
@@ -54,6 +62,10 @@ let
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kdenlive = callPackage ./kdenlive.nix {};
+    kdepim = callPackage ./kdepim.nix {};
+    # kdepimlibs = callPackage ./kdepimlibs.nix {};
+    kdepim-apps-libs = callPackage ./kdepim-apps-libs.nix {};
+    kdepim-runtime = callPackage ./kdepim-runtime.nix {};
     kdf = callPackage ./kdf.nix {};
     kdgantt2 = callPackage ./kdgantt2.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
@@ -63,6 +75,7 @@ let
     kimap = callPackage ./kimap.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kldap = callPackage ./kldap.nix {};
+    kmailtransport = callPackage ./kmailtransport.nix {};
     kmbox = callPackage ./kmbox.nix {};
     kmime = callPackage ./kmime.nix {};
     kompare = callPackage ./kompare.nix {};
@@ -70,12 +83,19 @@ let
     kontactinterface = callPackage ./kontactinterface.nix {};
     kpimtextedit = callPackage ./kpimtextedit.nix {};
     ktnef = callPackage ./ktnef.nix {};
+    libgravatar = callPackage ./libgravatar.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
+    libkdepim = callPackage ./libkdepim.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
     libkleo = callPackage ./libkleo.nix {};
     libkomparediff2 = callPackage ./libkomparediff2.nix {};
+    libksieve = callPackage ./libksieve.nix {};
+    mailcommon = callPackage ./mailcommon.nix {};
+    mailimporter = callPackage ./mailimporter.nix {};
+    messagelib = callPackage ./messagelib.nix {};
     okular = callPackage ./okular.nix {};
+    pimcommon = callPackage ./pimcommon.nix {};
     print-manager = callPackage ./print-manager.nix {};
     spectacle = callPackage ./spectacle.nix {};
     syndication = callPackage ./syndication.nix {};
diff --git a/pkgs/desktops/kde-5/applications/eventviews.nix b/pkgs/desktops/kde-5/applications/eventviews.nix
new file mode 100644
index 000000000000..9dde3e09c3ba
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/eventviews.nix
@@ -0,0 +1,63 @@
+{ akonadi
+, akonadi-calendar
+, akonadi-contacts
+, boost
+, calendarsupport
+, ecm
+, kcalcore
+, kcalutils
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdgantt2
+, kdoctools
+, kidentitymanagement
+, kitemmodels
+, kjobwidgets
+, kmime
+, kpimtextedit
+, kservice
+, kxmlgui
+, lib
+, libical
+, libkdepim
+, solid
+}:
+
+kdeApp {
+  name = "eventviews";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
+    akonadi-contacts
+    boost
+    calendarsupport
+    kcalcore
+    kcalutils
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdgantt2
+    kdoctools
+    kidentitymanagement
+    kitemmodels
+    kjobwidgets
+    kmime
+    kpimtextedit
+    kservice
+    kxmlgui
+    libical
+    libkdepim
+    solid
+  ];
+  propagatedBuildInputs = [
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/grantleetheme.nix b/pkgs/desktops/kde-5/applications/grantleetheme.nix
index 109170e0f14c..558d16dd1c2f 100644
--- a/pkgs/desktops/kde-5/applications/grantleetheme.nix
+++ b/pkgs/desktops/kde-5/applications/grantleetheme.nix
@@ -1,4 +1,4 @@
-{ extra-cmake-modules
+{ ecm
 , grantlee
 , kdeApp
 , ki18n
@@ -14,7 +14,7 @@ kdeApp {
     maintainers = with lib.maintainers; [ vandenoever ];
   };
   nativeBuildInputs = [
-    extra-cmake-modules
+    ecm
   ];
   buildInputs = [
     grantlee
diff --git a/pkgs/desktops/kde-5/applications/incidenceeditor.nix b/pkgs/desktops/kde-5/applications/incidenceeditor.nix
new file mode 100644
index 000000000000..e04b7e261864
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/incidenceeditor.nix
@@ -0,0 +1,75 @@
+{ akonadi
+, akonadi-calendar
+, akonadi-contacts
+, akonadi-mime
+, boost
+, calendarsupport
+, cyrus_sasl
+, eventviews
+, ecm
+, kcalcore
+, kcalutils
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdgantt2
+, kdoctools
+, kidentitymanagement
+, kitemmodels
+, kjobwidgets
+, kldap
+, kmailtransport
+, kmime
+, kpimtextedit
+, kservice
+, kxmlgui
+, lib
+, libical
+, libkdepim
+, openldap
+, solid
+}:
+
+kdeApp {
+  name = "incidenceeditor";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
+    akonadi-contacts
+    akonadi-mime
+    boost
+    calendarsupport
+    cyrus_sasl
+    eventviews
+    kcalcore
+    kcalutils
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepim-apps-libs
+    kdgantt2
+    kdoctools
+    kidentitymanagement
+    kitemmodels
+    kjobwidgets
+    kldap
+    kmailtransport
+    kmime
+    kpimtextedit
+    kservice
+    kxmlgui
+    libical
+    libkdepim
+    openldap
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/kalarmcal.nix b/pkgs/desktops/kde-5/applications/kalarmcal.nix
index dc261007ef79..d285ce5372d3 100644
--- a/pkgs/desktops/kde-5/applications/kalarmcal.nix
+++ b/pkgs/desktops/kde-5/applications/kalarmcal.nix
@@ -1,6 +1,6 @@
 { akonadi
 , boost
-, extra-cmake-modules
+, ecm
 , kcalcore
 , kdeApp
 , kdelibs4support
@@ -20,7 +20,7 @@ kdeApp {
     maintainers = with lib.maintainers; [ vandenoever ];
   };
   nativeBuildInputs = [
-    extra-cmake-modules
+    ecm
   ];
   buildInputs = [
     akonadi
diff --git a/pkgs/desktops/kde-5/applications/kcalutils.nix b/pkgs/desktops/kde-5/applications/kcalutils.nix
index 21c6d1a9833e..aa43e3a70cd0 100644
--- a/pkgs/desktops/kde-5/applications/kcalutils.nix
+++ b/pkgs/desktops/kde-5/applications/kcalutils.nix
@@ -1,4 +1,4 @@
-{ extra-cmake-modules
+{ ecm
 , grantlee
 , kcalcore
 , kconfig
@@ -21,7 +21,7 @@ kdeApp {
     maintainers = with lib.maintainers; [ vandenoever ];
   };
   nativeBuildInputs = [
-    extra-cmake-modules
+    ecm
   ];
   buildInputs = [
     grantlee
diff --git a/pkgs/desktops/kde-5/applications/kdenlive.nix b/pkgs/desktops/kde-5/applications/kdenlive.nix
index 00826060b69b..64a709d405c9 100644
--- a/pkgs/desktops/kde-5/applications/kdenlive.nix
+++ b/pkgs/desktops/kde-5/applications/kdenlive.nix
@@ -1,7 +1,7 @@
 { kdeApp
 , kdeWrapper
 , lib
-, extra-cmake-modules
+, ecm
 , kdoctools
 , qtscript
 , kactivities
@@ -35,7 +35,7 @@ let
 unwrapped = kdeApp {
   name = "kdenlive";
   nativeBuildInputs = [
-    extra-cmake-modules
+    ecm
     kdoctools
   ];
   buildInputs = [
diff --git a/pkgs/desktops/kde-5/applications/kdepim-apps-libs.nix b/pkgs/desktops/kde-5/applications/kdepim-apps-libs.nix
new file mode 100644
index 000000000000..e38676c86c3f
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kdepim-apps-libs.nix
@@ -0,0 +1,65 @@
+{ akonadi
+, akonadi-contacts
+, boost
+, cyrus_sasl
+, ecm
+, gpgmepp
+, grantlee
+, grantleetheme
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kimap
+, kitemmodels
+, kjobwidgets
+, kmime
+, kpimtextedit
+, kservice
+, kxmlgui
+, lib
+, libical
+, libkleo
+, pimcommon
+, qt5
+, solid
+}:
+
+kdeApp {
+  name = "kdepim-apps-libs";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-contacts
+    boost
+    cyrus_sasl
+    gpgmepp
+    grantlee
+    grantleetheme
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdoctools
+    kimap
+    kitemmodels
+    kjobwidgets
+    kmime
+    kpimtextedit
+    kservice
+    kxmlgui
+    libical
+    libkleo
+    pimcommon
+    qt5.qtwebengine
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/kdepim-runtime.nix b/pkgs/desktops/kde-5/applications/kdepim-runtime.nix
new file mode 100644
index 000000000000..512b422172e0
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kdepim-runtime.nix
@@ -0,0 +1,63 @@
+{ akonadi
+, akonadi-calendar
+, boost
+, cyrus_sasl
+, ecm
+, kalarmcal
+, kcalcore
+, kcalutils
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kholidays
+, kidentitymanagement
+, kimap
+, kmailtransport
+, kmbox
+, kmime
+, knotifyconfig
+, kpimtextedit
+, kross
+, lib
+, libical
+, qt5
+, shared_mime_info
+, syndication
+}:
+
+kdeApp {
+  name = "kdepim-runtime";
+  meta = {
+    license = with lib.licenses; [ gpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
+    boost
+    cyrus_sasl
+    kalarmcal
+    kcalcore
+    kcalutils
+    kcontacts
+    kdelibs4support
+    kdoctools
+    kholidays
+    kidentitymanagement
+    kimap
+    kmailtransport
+    kmbox
+    kmime
+    knotifyconfig
+    kpimtextedit
+    kross
+    libical
+    qt5.qtwebengine
+    shared_mime_info
+    syndication
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/kdepim.nix b/pkgs/desktops/kde-5/applications/kdepim.nix
new file mode 100644
index 000000000000..91c274d527e4
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kdepim.nix
@@ -0,0 +1,129 @@
+{ akonadi
+, akonadi-calendar
+, akonadi-contacts
+, akonadi-mime
+, akonadi-notes
+, akonadi-search
+, boost
+, calendarsupport
+, cyrus_sasl
+, eventviews
+, ecm
+, gpgmepp
+, grantlee
+, grantleetheme
+, incidenceeditor
+, kalarmcal
+, kblog
+, kcalcore
+, kcalutils
+, kcmutils
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdepim-runtime
+, kdgantt2
+, kdnssd
+, kdoctools
+, kholidays
+, kidentitymanagement
+, kimap
+, kldap
+, kmailtransport
+, kmbox
+, kmime
+, knewstuff
+, knotifyconfig
+, kontactinterface
+, kpimtextedit
+, kross
+, ktexteditor
+, ktnef
+, kxmlrpcclient
+, lib
+, libgravatar
+, libical
+, libkdepim
+, libkleo
+, libksieve
+, mailcommon
+, mailimporter
+, messagelib
+, openldap
+, pimcommon
+, qt5
+, syndication
+}:
+
+kdeApp {
+  name = "kdepim";
+  meta = {
+    description = "KDE PIM tools";
+    longDescription = ''
+      Contains various personal information management tools for KDE, such as an organizer.
+    '';
+    license = with lib.licenses; [ gpl2 ];
+    homepage = http://pim.kde.org;
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
+    akonadi-contacts
+    akonadi-mime
+    akonadi-notes
+    akonadi-search
+    boost
+    calendarsupport
+    cyrus_sasl
+    eventviews
+    gpgmepp
+    grantlee
+    grantleetheme
+    incidenceeditor
+    kalarmcal
+    kblog
+    kcalcore
+    kcalutils
+    kcmutils
+    kcontacts
+    kdelibs4support
+    kdepim-apps-libs
+    kdgantt2
+    kdnssd
+    kdoctools
+    kholidays
+    kidentitymanagement
+    kimap
+    kldap
+    kmailtransport
+    kmbox
+    kmime
+    knewstuff
+    knotifyconfig
+    kontactinterface
+    kpimtextedit
+    kross
+    ktexteditor
+    ktnef
+    kxmlrpcclient
+    libgravatar
+    libical
+    libkdepim
+    libkleo
+    libksieve
+    mailcommon
+    mailimporter
+    messagelib
+    openldap
+    pimcommon
+    qt5.qtwebengine
+    qt5.qtx11extras
+    syndication
+  ];
+  propagatedUserEnvPkgs = [ akonadi kdepim-runtime ];
+}
diff --git a/pkgs/desktops/kde-5/applications/kdepimlibs.nix b/pkgs/desktops/kde-5/applications/kdepimlibs.nix
new file mode 100644
index 000000000000..c1065c30dc06
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kdepimlibs.nix
@@ -0,0 +1,49 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, ecm
+, grantlee
+, kcalcore
+, kcontacts
+, kdbusaddons
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kio
+, kitemmodels
+, kldap
+, kmbox
+, kmime
+, lib
+, libical
+, openldap
+}:
+
+kdeApp {
+  name = "kdepimlibs";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    cyrus_sasl
+    grantlee
+    kcalcore
+    kcontacts
+    kdbusaddons
+    kdelibs4support
+    kdoctools
+    kio
+    kitemmodels
+    kldap
+    kmbox
+    kmime
+    libical
+    openldap
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/kidentitymanagement.nix b/pkgs/desktops/kde-5/applications/kidentitymanagement.nix
index 6035f9264bea..3f5661f1e28c 100644
--- a/pkgs/desktops/kde-5/applications/kidentitymanagement.nix
+++ b/pkgs/desktops/kde-5/applications/kidentitymanagement.nix
@@ -1,4 +1,4 @@
-{ extra-cmake-modules
+{ ecm
 , kcompletion
 , kcoreaddons
 , kdeApp
@@ -18,7 +18,7 @@ kdeApp {
     maintainers = with lib.maintainers; [ vandenoever ];
   };
   nativeBuildInputs = [
-    extra-cmake-modules
+    ecm
   ];
   buildInputs = [
     kcompletion
diff --git a/pkgs/desktops/kde-5/applications/kmailtransport.nix b/pkgs/desktops/kde-5/applications/kmailtransport.nix
new file mode 100644
index 000000000000..8cc733594b90
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/kmailtransport.nix
@@ -0,0 +1,35 @@
+{ akonadi
+, akonadi-mime
+, boost
+, cyrus_sasl
+, ecm
+, kcmutils
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kitemmodels
+, kmime
+, lib
+}:
+
+kdeApp {
+  name = "kmailtransport";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-mime
+    boost
+    cyrus_sasl
+    kcmutils
+    kdelibs4support
+    kdoctools
+    kitemmodels
+    kmime
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/kpimtextedit.nix b/pkgs/desktops/kde-5/applications/kpimtextedit.nix
index 3164adbddb67..ddd0a8ae3bfe 100644
--- a/pkgs/desktops/kde-5/applications/kpimtextedit.nix
+++ b/pkgs/desktops/kde-5/applications/kpimtextedit.nix
@@ -1,4 +1,4 @@
-{ extra-cmake-modules
+{ ecm
 , grantlee
 , kcoreaddons
 , kdeApp
@@ -18,7 +18,7 @@ kdeApp {
     maintainers = with lib.maintainers; [ vandenoever ];
   };
   nativeBuildInputs = [
-    extra-cmake-modules
+    ecm
   ];
   buildInputs = [
     grantlee
diff --git a/pkgs/desktops/kde-5/applications/libgravatar.nix b/pkgs/desktops/kde-5/applications/libgravatar.nix
new file mode 100644
index 000000000000..fd8fed5fbbf1
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/libgravatar.nix
@@ -0,0 +1,57 @@
+{ akonadi
+, akonadi-contacts
+, boost
+, cyrus_sasl
+, ecm
+, kcalcore
+, kconfig
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, ki18n
+, kimap
+, kitemmodels
+, kjobwidgets
+, kmime
+, ktextwidgets
+, kwidgetsaddons
+, kxmlgui
+, lib
+, libical
+, pimcommon
+, solid
+}:
+
+kdeApp {
+  name = "libgravatar";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-contacts
+    boost
+    cyrus_sasl
+    kcalcore
+    kconfig
+    kcontacts
+    kdelibs4support
+    kdoctools
+    ki18n
+    kimap
+    kitemmodels
+    kjobwidgets
+    kmime
+    ktextwidgets
+    kwidgetsaddons
+    kxmlgui
+    libical
+    pimcommon
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/libkdepim.nix b/pkgs/desktops/kde-5/applications/libkdepim.nix
new file mode 100644
index 000000000000..3814be064244
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/libkdepim.nix
@@ -0,0 +1,59 @@
+{ akonadi
+, akonadi-mime
+, akonadi-contacts
+, akonadi-search
+, boost
+, cyrus_sasl
+, ecm
+, kcalcore
+, kcmutils
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kitemmodels
+, kjobwidgets
+, kldap
+, kmime
+, kservice
+, kxmlgui
+, lib
+, libical
+, openldap
+, solid
+}:
+
+kdeApp {
+  name = "libkdepim";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-mime
+    akonadi-contacts
+    akonadi-search
+    boost
+    cyrus_sasl
+    kcalcore
+    kcmutils
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdoctools
+    kitemmodels
+    kjobwidgets
+    kldap
+    kmime
+    kservice
+    kxmlgui
+    libical
+    openldap
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/libksieve.nix b/pkgs/desktops/kde-5/applications/libksieve.nix
new file mode 100644
index 000000000000..6b058b2e066b
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/libksieve.nix
@@ -0,0 +1,71 @@
+{ akonadi
+, akonadi-contacts
+, akonadi-mime
+, boost
+, cyrus_sasl
+, ecm
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdgantt2
+, kdoctools
+, kidentitymanagement
+, kimap
+, kitemmodels
+, kjobwidgets
+, kmailtransport
+, kmime
+, knewstuff
+, kpimtextedit
+, kservice
+, kxmlgui
+, lib
+, libical
+, libkdepim
+, pimcommon
+, qt5
+, solid
+}:
+
+kdeApp {
+  name = "libksieve";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-contacts
+    akonadi-mime
+    boost
+    cyrus_sasl
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepim-apps-libs
+    kdgantt2
+    kdoctools
+    kidentitymanagement
+    kimap
+    kitemmodels
+    kjobwidgets
+    kmailtransport
+    kmime
+    knewstuff
+    kpimtextedit
+    kservice
+    kxmlgui
+    libical
+    libkdepim
+    pimcommon
+    qt5.qtwebengine
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/mailcommon.nix b/pkgs/desktops/kde-5/applications/mailcommon.nix
new file mode 100644
index 000000000000..20bab7df1593
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/mailcommon.nix
@@ -0,0 +1,77 @@
+{ akonadi
+, akonadi-contacts
+, akonadi-mime
+, boost
+, cyrus_sasl
+, ecm
+, gpgmepp
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kidentitymanagement
+, kimap
+, kitemmodels
+, kjobwidgets
+, kldap
+, kmailtransport
+, kmime
+, kpimtextedit
+, kservice
+, kxmlgui
+, lib
+, libical
+, libkdepim
+, libkleo
+, mailimporter
+, messagelib
+, openldap
+, pimcommon
+, qt5
+, solid
+}:
+
+kdeApp {
+  name = "mailcommon";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-contacts
+    akonadi-mime
+    boost
+    cyrus_sasl
+    gpgmepp
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdoctools
+    kidentitymanagement
+    kimap
+    kitemmodels
+    kjobwidgets
+    kldap
+    kmailtransport
+    kmime
+    kpimtextedit
+    kservice
+    kxmlgui
+    libical
+    libkdepim
+    libkleo
+    mailimporter
+    messagelib
+    openldap
+    pimcommon
+    qt5.qtwebengine
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/mailimporter.nix b/pkgs/desktops/kde-5/applications/mailimporter.nix
new file mode 100644
index 000000000000..e18754a69e16
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/mailimporter.nix
@@ -0,0 +1,59 @@
+{ akonadi
+, akonadi-contacts
+, akonadi-mime
+, boost
+, ecm
+, karchive
+, kcalcore
+, kcompletion
+, kconfig
+, kcontacts
+, kcoreaddons
+, kdeApp
+, kdelibs4support
+, kdoctools
+, ki18n
+, kitemmodels
+, kjobwidgets
+, kmime
+, kservice
+, kxmlgui
+, lib
+, libical
+, libkdepim
+, solid
+}:
+
+kdeApp {
+  name = "mailimporter";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-contacts
+    akonadi-mime
+    boost
+    karchive
+    kcalcore
+    kcompletion
+    kconfig
+    kcontacts
+    kcoreaddons
+    kdelibs4support
+    kdoctools
+    ki18n
+    kitemmodels
+    kjobwidgets
+    kmime
+    kservice
+    kxmlgui
+    libical
+    libkdepim
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/messagelib.nix b/pkgs/desktops/kde-5/applications/messagelib.nix
new file mode 100644
index 000000000000..bd63e4724327
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/messagelib.nix
@@ -0,0 +1,90 @@
+{ akonadi
+, akonadi-contacts
+, akonadi-mime
+, akonadi-notes
+, akonadi-search
+, boost
+, cyrus_sasl
+, eventviews
+, ecm
+, gpgmepp
+, grantlee
+, grantleetheme
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdoctools
+, kidentitymanagement
+, kimap
+, kitemmodels
+, kjobwidgets
+, kldap
+, kmailtransport
+, kmbox
+, kmime
+, kpimtextedit
+, kservice
+, kxmlgui
+, lib
+, libgravatar
+, libical
+, libkdepim
+, libkleo
+, openldap
+, pimcommon
+, qt5
+, solid
+}:
+
+kdeApp {
+  name = "messagelib";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-contacts
+    akonadi-mime
+    akonadi-notes
+    akonadi-search
+    boost
+    cyrus_sasl
+    eventviews
+    gpgmepp
+    grantlee
+    grantleetheme
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepim-apps-libs
+    kdoctools
+    kidentitymanagement
+    kimap
+    kitemmodels
+    kjobwidgets
+    kldap
+    kmailtransport
+    kmbox
+    kmime
+    kpimtextedit
+    kservice
+    kxmlgui
+    libgravatar
+    libical
+    libkdepim
+    libkleo
+    openldap
+    pimcommon
+    qt5.qtwebengine
+    qt5.qtwebkit
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications/pimcommon.nix b/pkgs/desktops/kde-5/applications/pimcommon.nix
new file mode 100644
index 000000000000..1685acfe7cba
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications/pimcommon.nix
@@ -0,0 +1,63 @@
+{ akonadi
+, akonadi-mime
+, akonadi-contacts
+, boost
+, cyrus_sasl
+, ecm
+, grantlee
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kimap
+, kitemmodels
+, kjobwidgets
+, kmime
+, knewstuff
+, kpimtextedit
+, kservice
+, kxmlgui
+, lib
+, libical
+, libkdepim
+, qt5
+, solid
+}:
+
+kdeApp {
+  name = "pimcommon";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    ecm
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-mime
+    akonadi-contacts
+    boost
+    cyrus_sasl
+    grantlee
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdoctools
+    kimap
+    kitemmodels
+    kjobwidgets
+    kmime
+    knewstuff
+    kpimtextedit
+    kservice
+    kxmlgui
+    libical
+    libkdepim
+    qt5.qtwebengine
+    solid
+  ];
+}
diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index 4b214c37a698..9cea9b44af31 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -99,6 +99,7 @@ let
     kdelibs4support = callPackage ./kdelibs4support {};
     kdesignerplugin = callPackage ./kdesignerplugin.nix {};
     kdesu = callPackage ./kdesu.nix {};
+    kdewebkit = callPackage ./kdewebkit.nix {};
     kdnssd = callPackage ./kdnssd.nix {};
     kdoctools = callPackage ./kdoctools {};
     kemoticons = callPackage ./kemoticons.nix {};
diff --git a/pkgs/development/libraries/kde-frameworks/kdewebkit.nix b/pkgs/development/libraries/kde-frameworks/kdewebkit.nix
new file mode 100644
index 000000000000..8f593544e2e6
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/kdewebkit.nix
@@ -0,0 +1,15 @@
+{ kdeFramework, lib
+, extra-cmake-modules
+, kconfig
+, kcoreaddons
+, kio
+, kparts
+, qt5
+}:
+
+kdeFramework {
+  name = "kdewebkit";
+  meta = { maintainers = [ lib.maintainers.ttuegel ]; };
+  nativeBuildInputs = [ extra-cmake-modules ];
+  buildInputs = [ kconfig kcoreaddons kio qt5.qtwebkit kparts ];
+}
