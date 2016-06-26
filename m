From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] kde5.kdepim: init at 16.04.2
Date: Sun, 26 Jun 2016 23:31:40 +0000
Message-ID: <16537.patch.b3350db04b10@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/b3350db04b10212c118fe8e8dfc96aa9c8feddca
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications-16.04/akonadi-calendar.nix   |  51 +++++++
 .../applications-16.04/akonadi-search.nix     |  49 +++++++
 .../applications-16.04/calendarsupport.nix    |  65 +++++++++
 .../kde-5/applications-16.04/default.nix      |  19 +++
 .../kde-5/applications-16.04/eventviews.nix   |  63 +++++++++
 .../applications-16.04/incidenceeditor.nix    |  73 ++++++++++
 .../applications-16.04/kdepim-apps-libs.nix   |  67 +++++++++
 .../applications-16.04/kdepim-runtime.nix     |  65 +++++++++
 .../kde-5/applications-16.04/kdepim.nix       | 127 ++++++++++++++++++
 .../kde-5/applications-16.04/kdepimlibs.nix   |  51 +++++++
 .../applications-16.04/kmailtransport.nix     |  35 +++++
 .../kde-5/applications-16.04/libgravatar.nix  |  57 ++++++++
 .../kde-5/applications-16.04/libkdepim.nix    |  57 ++++++++
 .../kde-5/applications-16.04/libksieve.nix    |  69 ++++++++++
 .../kde-5/applications-16.04/mailcommon.nix   |  77 +++++++++++
 .../kde-5/applications-16.04/mailimporter.nix |  57 ++++++++
 .../kde-5/applications-16.04/messagelib.nix   |  87 ++++++++++++
 .../kde-5/applications-16.04/pimcommon.nix    |  61 +++++++++
 18 files changed, 1130 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/akonadi-search.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/calendarsupport.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/eventviews.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/incidenceeditor.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepim-apps-libs.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepim.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/libgravatar.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/libkdepim.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/libksieve.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/mailcommon.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/mailimporter.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/messagelib.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/pimcommon.nix

diff --git a/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix b/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
new file mode 100644
index 000000000000..bb161ccd1cf4
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
@@ -0,0 +1,51 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, kcalcore
+, kcalutils
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    cyrus_sasl
+    kcalcore
+    kcalutils
+    kcontacts
+    kdelibs4support
+    kdepimlibs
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/akonadi-search.nix b/pkgs/desktops/kde-5/applications-16.04/akonadi-search.nix
new file mode 100644
index 000000000000..b29503773f55
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/akonadi-search.nix
@@ -0,0 +1,49 @@
+{ akonadi
+, boost
+, extra-cmake-modules
+, kcalcore
+, kcmutils
+, kconfig
+, kcontacts
+, kcrash
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    kcalcore
+    kcmutils
+    kconfig
+    kcontacts
+    kcrash
+    kdelibs4support
+    kdepimlibs
+    kdoctools
+    ki18n
+    kitemmodels
+    kmime
+    krunner
+    libical
+    xapian
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/calendarsupport.nix b/pkgs/desktops/kde-5/applications-16.04/calendarsupport.nix
new file mode 100644
index 000000000000..db88532bd1d9
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/calendarsupport.nix
@@ -0,0 +1,65 @@
+{ akonadi
+, akonadi-calendar
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, kcalcore
+, kcalutils
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
+    boost
+    cyrus_sasl
+    kcalcore
+    kcalutils
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepim-apps-libs
+    kdepimlibs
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index c4300402e063..a81c2515c56c 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -32,10 +32,14 @@ let
     kdelibs = callPackage ./kdelibs { inherit (pkgs) attica phonon; };
 
     akonadi = callPackage ./akonadi.nix {};
+    akonadi-calendar = callPackage ./akonadi-calendar.nix {};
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
@@ -43,6 +47,7 @@ let
     gpgmepp = callPackage ./gpgmepp.nix {};
     grantleetheme = callPackage ./grantleetheme.nix {};
     gwenview = callPackage ./gwenview.nix {};
+    incidenceeditor = callPackage ./incidenceeditor.nix {};
     kalarmcal = callPackage ./kalarmcal.nix {};
     kate = callPackage ./kate.nix {};
     kblog = callPackage ./kblog.nix {};
@@ -53,6 +58,10 @@ let
     kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
+    kdepim = callPackage ./kdepim.nix {};
+    kdepim-apps-libs = callPackage ./kdepim-apps-libs.nix {};
+    kdepim-runtime = callPackage ./kdepim-runtime.nix {};
+    kdepimlibs = callPackage ./kdepimlibs.nix {};
     kdgantt2 = callPackage ./kdgantt2.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
@@ -61,19 +70,29 @@ let
     kimap = callPackage ./kimap.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
     kldap = callPackage ./kldap.nix {};
+    kmailtransport = callPackage ./kmailtransport.nix {};
     kmbox = callPackage ./kmbox.nix {};
+    kmbox = callPackage ./kmbox.nix {};
+    kmime = callPackage ./kmime.nix {};
     kmime = callPackage ./kmime.nix {};
     kompare = callPackage ./kompare.nix {};
     konsole = callPackage ./konsole.nix {};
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/eventviews.nix b/pkgs/desktops/kde-5/applications-16.04/eventviews.nix
new file mode 100644
index 000000000000..e92998e32bfd
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/eventviews.nix
@@ -0,0 +1,63 @@
+{ akonadi
+, akonadi-calendar
+, boost
+, calendarsupport
+, extra-cmake-modules
+, kcalcore
+, kcalutils
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
+    boost
+    calendarsupport
+    kcalcore
+    kcalutils
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepimlibs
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/incidenceeditor.nix b/pkgs/desktops/kde-5/applications-16.04/incidenceeditor.nix
new file mode 100644
index 000000000000..43636a227905
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/incidenceeditor.nix
@@ -0,0 +1,73 @@
+{ akonadi
+, akonadi-calendar
+, boost
+, calendarsupport
+, cyrus_sasl
+, eventviews
+, extra-cmake-modules
+, kcalcore
+, kcalutils
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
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
+    kdepimlibs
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim-apps-libs.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim-apps-libs.nix
new file mode 100644
index 000000000000..ad61d17e8169
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim-apps-libs.nix
@@ -0,0 +1,67 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, gpgmepp
+, grantlee
+, grantleetheme
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepimlibs
+, kdewebkit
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    cyrus_sasl
+    gpgmepp
+    grantlee
+    grantleetheme
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepimlibs
+    kdewebkit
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
+    qt5.qtwebkit
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix
new file mode 100644
index 000000000000..0a705f52572d
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim-runtime.nix
@@ -0,0 +1,65 @@
+{ akonadi
+, akonadi-calendar
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, kalarmcal
+, kcalcore
+, kcalutils
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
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
+    kdepimlibs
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
+    qt5.qtwebkit
+    shared_mime_info
+    syndication
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
new file mode 100644
index 000000000000..33184cf58999
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
@@ -0,0 +1,127 @@
+{ akonadi
+, akonadi-calendar
+, akonadi-search
+, boost
+, calendarsupport
+, cyrus_sasl
+, eventviews
+, extra-cmake-modules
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
+, kdepimlibs
+, kdewebkit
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-calendar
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
+    kdepimlibs
+    kdewebkit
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
+    qt5.qtwebkit
+    qt5.qtx11extras
+    syndication
+  ];
+  propagatedUserEnvPkgs = [ akonadi kdepimlibs kdepim-runtime ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix b/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
new file mode 100644
index 000000000000..16f75bfe5a3b
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
@@ -0,0 +1,51 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, extra-cmake-modules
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
+, qt5
+}:
+
+kdeApp {
+  name = "kdepimlibs";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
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
+    qt5.qtwebkit
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix b/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
new file mode 100644
index 000000000000..1cd55c2b9fd8
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
@@ -0,0 +1,35 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, kcmutils
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    cyrus_sasl
+    kcmutils
+    kdelibs4support
+    kdepimlibs
+    kdoctools
+    kitemmodels
+    kmime
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/libgravatar.nix b/pkgs/desktops/kde-5/applications-16.04/libgravatar.nix
new file mode 100644
index 000000000000..4da7ab1888db
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/libgravatar.nix
@@ -0,0 +1,57 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, kcalcore
+, kconfig
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    cyrus_sasl
+    kcalcore
+    kconfig
+    kcontacts
+    kdelibs4support
+    kdepimlibs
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/libkdepim.nix b/pkgs/desktops/kde-5/applications-16.04/libkdepim.nix
new file mode 100644
index 000000000000..6603dbca5e37
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/libkdepim.nix
@@ -0,0 +1,57 @@
+{ akonadi
+, akonadi-search
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, kcalcore
+, kcmutils
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    akonadi-search
+    boost
+    cyrus_sasl
+    kcalcore
+    kcmutils
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepimlibs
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/libksieve.nix b/pkgs/desktops/kde-5/applications-16.04/libksieve.nix
new file mode 100644
index 000000000000..f012f102e8b5
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/libksieve.nix
@@ -0,0 +1,69 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    cyrus_sasl
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepim-apps-libs
+    kdepimlibs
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
+    qt5.qtwebkit
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/mailcommon.nix b/pkgs/desktops/kde-5/applications-16.04/mailcommon.nix
new file mode 100644
index 000000000000..753acb9ac572
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/mailcommon.nix
@@ -0,0 +1,77 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, gpgmepp
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepimlibs
+, kdewebkit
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    cyrus_sasl
+    gpgmepp
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepimlibs
+    kdewebkit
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
+    qt5.qtwebkit
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/mailimporter.nix b/pkgs/desktops/kde-5/applications-16.04/mailimporter.nix
new file mode 100644
index 000000000000..6fbf9371ff56
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/mailimporter.nix
@@ -0,0 +1,57 @@
+{ akonadi
+, boost
+, extra-cmake-modules
+, karchive
+, kcalcore
+, kcompletion
+, kconfig
+, kcontacts
+, kcoreaddons
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    karchive
+    kcalcore
+    kcompletion
+    kconfig
+    kcontacts
+    kcoreaddons
+    kdelibs4support
+    kdepimlibs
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/messagelib.nix b/pkgs/desktops/kde-5/applications-16.04/messagelib.nix
new file mode 100644
index 000000000000..28f8895f2b1a
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/messagelib.nix
@@ -0,0 +1,87 @@
+{ akonadi
+, akonadi-search
+, boost
+, cyrus_sasl
+, eventviews
+, extra-cmake-modules
+, gpgmepp
+, grantlee
+, grantleetheme
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepim-apps-libs
+, kdepimlibs
+, kdewebkit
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
+, solid
+, qt5
+}:
+
+kdeApp {
+  name = "messagelib";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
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
+    kdepimlibs
+    kdewebkit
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
+    solid
+    qt5.qtwebkit
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/pimcommon.nix b/pkgs/desktops/kde-5/applications-16.04/pimcommon.nix
new file mode 100644
index 000000000000..9b4d3d75baa7
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/pimcommon.nix
@@ -0,0 +1,61 @@
+{ akonadi
+, boost
+, cyrus_sasl
+, extra-cmake-modules
+, grantlee
+, kcalcore
+, kcompletion
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdepimlibs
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
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    akonadi
+    boost
+    cyrus_sasl
+    grantlee
+    kcalcore
+    kcompletion
+    kcontacts
+    kdelibs4support
+    kdepimlibs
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
+    qt5.qtwebkit
+    solid
+  ];
+}
