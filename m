From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kdepim: init at 16.04.2
Date: Sun, 26 Jun 2016 15:00:57 +0000
Message-ID: <16519.patch.4f3a5b0532b6@nixpkgs.nixlore.dev>
In-Reply-To: <16519@nixpkgs.nixlore.dev>
References: <16519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16519/commits/4f3a5b0532b61ec62a118c66aaafe650bfaa8435
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications-16.04/akonadi-calendar.nix   |  51 ++++++++
 .../applications-16.04/akonadi-search.nix     |  49 ++++++++
 .../kde-5/applications-16.04/akonadi.nix      |  31 +++++
 .../applications-16.04/calendarsupport.nix    |  65 ++++++++++
 .../kde-5/applications-16.04/default.nix      |  35 ++++++
 .../kde-5/applications-16.04/eventviews.nix   |  63 ++++++++++
 .../applications-16.04/grantleetheme.nix      |  25 ++++
 .../applications-16.04/incidenceeditor.nix    |  73 +++++++++++
 .../kde-5/applications-16.04/kalarmcal.nix    |  35 ++++++
 .../kde-5/applications-16.04/kblog.nix        |  35 ++++++
 .../kde-5/applications-16.04/kcalcore.nix     |  23 ++++
 .../kde-5/applications-16.04/kcalutils.nix    |  37 ++++++
 .../kde-5/applications-16.04/kcontacts.nix    |  25 ++++
 .../applications-16.04/kdepim-apps-libs.nix   |  63 ++++++++++
 .../kde-5/applications-16.04/kdepim.nix       | 119 ++++++++++++++++++
 .../kde-5/applications-16.04/kdepimlibs.nix   |  52 ++++++++
 .../kde-5/applications-16.04/kdgantt2.nix     |  19 +++
 .../kde-5/applications-16.04/kholidays.nix    |  15 +++
 .../kidentitymanagement.nix                   |  31 +++++
 .../kde-5/applications-16.04/kimap.nix        |  27 ++++
 .../kde-5/applications-16.04/kldap.nix        |  25 ++++
 .../applications-16.04/kmailtransport.nix     |  35 ++++++
 .../kde-5/applications-16.04/kmbox.nix        |  19 +++
 .../kde-5/applications-16.04/kmime.nix        |  21 ++++
 .../applications-16.04/kontactinterface.nix   |  29 +++++
 .../kde-5/applications-16.04/kpimtextedit.nix |  31 +++++
 .../kde-5/applications-16.04/ktnef.nix        |  29 +++++
 .../kde-5/applications-16.04/libgravatar.nix  |  57 +++++++++
 .../kde-5/applications-16.04/libkdepim.nix    |  57 +++++++++
 .../kde-5/applications-16.04/libkleo.nix      |  35 ++++++
 .../kde-5/applications-16.04/libksieve.nix    |  70 +++++++++++
 .../kde-5/applications-16.04/mailcommon.nix   |  73 +++++++++++
 .../kde-5/applications-16.04/mailimporter.nix |  57 +++++++++
 .../kde-5/applications-16.04/messagelib.nix   |  84 +++++++++++++
 .../kde-5/applications-16.04/pimcommon.nix    |  60 +++++++++
 .../kde-5/applications-16.04/syndication.nix  |  19 +++
 36 files changed, 1574 insertions(+)
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/akonadi-calendar.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/akonadi-search.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/akonadi.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/calendarsupport.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/eventviews.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/grantleetheme.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/incidenceeditor.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kalarmcal.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kblog.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kcalutils.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepim-apps-libs.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepim.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kdgantt2.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kholidays.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kidentitymanagement.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kimap.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kldap.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmailtransport.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmbox.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kmime.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kontactinterface.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/ktnef.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/libgravatar.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/libkdepim.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/libkleo.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/libksieve.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/mailcommon.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/mailimporter.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/messagelib.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/pimcommon.nix
 create mode 100644 pkgs/desktops/kde-5/applications-16.04/syndication.nix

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
diff --git a/pkgs/desktops/kde-5/applications-16.04/akonadi.nix b/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
new file mode 100644
index 000000000000..ea6edadccc91
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/akonadi.nix
@@ -0,0 +1,31 @@
+{ boost
+, extra-cmake-modules
+, kdeApp
+, kdesignerplugin
+, kitemmodels
+, lib
+, mariadb
+, postgresql
+}:
+
+kdeApp {
+  name = "akonadi";
+  meta = {
+    description = "KDE PIM Storage Service";
+    license = with lib.licenses; [ lgpl2 ];
+    homepage = http://pim.kde.org/akonadi;
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    boost
+    kdesignerplugin
+    kitemmodels
+  ];
+  propagatedBuildInputs = [
+    mariadb
+    postgresql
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
index bb011f091d1a..837e434d3710 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -31,29 +31,64 @@ let
 
     kdelibs = callPackage ./kdelibs { inherit (pkgs) attica phonon; };
 
+    akonadi = callPackage ./akonadi.nix {};
+    akonadi-calendar = callPackage ./akonadi-calendar.nix {};
+    akonadi-search = callPackage ./akonadi-search.nix {};
     ark = callPackage ./ark.nix {};
     baloo-widgets = callPackage ./baloo-widgets.nix {};
+    calendarsupport = callPackage ./calendarsupport.nix {};
     dolphin = callPackage ./dolphin.nix {};
     dolphin-plugins = callPackage ./dolphin-plugins.nix {};
+    eventviews = callPackage ./eventviews.nix {};
     ffmpegthumbs = callPackage ./ffmpegthumbs.nix {};
     filelight = callPackage ./filelight.nix {};
     gpgmepp = callPackage ./gpgmepp.nix {};
+    grantleetheme = callPackage ./grantleetheme.nix {};
     gwenview = callPackage ./gwenview.nix {};
+    incidenceeditor = callPackage ./incidenceeditor.nix {};
+    kalarmcal = callPackage ./kalarmcal.nix {};
     kate = callPackage ./kate.nix {};
+    kblog = callPackage ./kblog.nix {};
     kcalc = callPackage ./kcalc.nix {};
+    kcalcore = callPackage ./kcalcore.nix {};
+    kcalutils = callPackage ./kcalutils.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
+    kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
+    kdepim = callPackage ./kdepim.nix {};
+    kdepim-apps-libs = callPackage ./kdepim-apps-libs.nix {};
+    kdepimlibs = callPackage ./kdepimlibs.nix {};
+    kdgantt2 = callPackage ./kdgantt2.nix {};
     kgpg = callPackage ./kgpg.nix { inherit (pkgs.kde4) kdepimlibs; };
     khelpcenter = callPackage ./khelpcenter.nix {};
+    kholidays = callPackage ./kholidays.nix {};
+    kidentitymanagement = callPackage ./kidentitymanagement.nix {};
+    kimap = callPackage ./kimap.nix {};
     kio-extras = callPackage ./kio-extras.nix {};
+    kldap = callPackage ./kldap.nix {};
+    kmailtransport = callPackage ./kmailtransport.nix {};
+    kmbox = callPackage ./kmbox.nix {};
+    kmime = callPackage ./kmime.nix {};
     konsole = callPackage ./konsole.nix {};
+    kontactinterface = callPackage ./kontactinterface.nix {};
+    kpimtextedit = callPackage ./kpimtextedit.nix {};
+    ktnef = callPackage ./ktnef.nix {};
+    libgravatar = callPackage ./libgravatar.nix {};
     libkdcraw = callPackage ./libkdcraw.nix {};
+    libkdepim = callPackage ./libkdepim.nix {};
     libkexiv2 = callPackage ./libkexiv2.nix {};
     libkipi = callPackage ./libkipi.nix {};
+    libkleo = callPackage ./libkleo.nix {};
+    libksieve = callPackage ./libksieve.nix {};
+    mailcommon = callPackage ./mailcommon.nix {};
+    mailimporter = callPackage ./mailimporter.nix {};
+    messagelib = callPackage ./messagelib.nix {};
     okular = callPackage ./okular.nix {};
+    pimcommon = callPackage ./pimcommon.nix {};
     print-manager = callPackage ./print-manager.nix {};
     spectacle = callPackage ./spectacle.nix {};
+    syndication = callPackage ./syndication.nix {};
 
     l10n = pkgs.recurseIntoAttrs (import ./l10n.nix { inherit callPackage lib pkgs; });
   };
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/grantleetheme.nix b/pkgs/desktops/kde-5/applications-16.04/grantleetheme.nix
new file mode 100644
index 000000000000..109170e0f14c
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/grantleetheme.nix
@@ -0,0 +1,25 @@
+{ extra-cmake-modules
+, grantlee
+, kdeApp
+, ki18n
+, kiconthemes
+, knewstuff
+, lib
+}:
+
+kdeApp {
+  name = "grantleetheme";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    grantlee
+    ki18n
+    kiconthemes
+    knewstuff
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/kalarmcal.nix b/pkgs/desktops/kde-5/applications-16.04/kalarmcal.nix
new file mode 100644
index 000000000000..90a2e8d89e37
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kalarmcal.nix
@@ -0,0 +1,35 @@
+{ akonadi
+, boost
+, extra-cmake-modules
+, kcalcore
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kholidays
+, kidentitymanagement
+, kpimtextedit
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "kalarmcal";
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
+    kdelibs4support
+    kdoctools
+    kholidays
+    kidentitymanagement
+    kpimtextedit
+    libical
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kblog.nix b/pkgs/desktops/kde-5/applications-16.04/kblog.nix
new file mode 100644
index 000000000000..ed408e045c0a
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kblog.nix
@@ -0,0 +1,35 @@
+{ extra-cmake-modules
+, kcalcore
+, kcoreaddons
+, kdeApp
+, kdelibs4support
+, kdoctools
+, kio
+, kxmlrpcclient
+, lib
+, libical
+, syndication
+}:
+
+kdeApp {
+  name = "kblog";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcalcore
+    kcoreaddons
+    kdelibs4support
+    kdoctools
+    kio
+    kxmlrpcclient
+    libical
+    syndication
+  ];
+  propagatedBuildInputs = [
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix b/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
new file mode 100644
index 000000000000..3c5729013831
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kcalcore.nix
@@ -0,0 +1,23 @@
+{ extra-cmake-modules
+, kdeApp
+, kdelibs4support
+, kdoctools
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "kcalcore";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kdelibs4support
+    kdoctools
+    libical
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcalutils.nix b/pkgs/desktops/kde-5/applications-16.04/kcalutils.nix
new file mode 100644
index 000000000000..c98d7529af6a
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kcalutils.nix
@@ -0,0 +1,37 @@
+{ extra-cmake-modules
+, grantlee
+, kcalcore
+, kconfig
+, kcoreaddons
+, kdeApp
+, kdelibs4support
+, kdoctools
+, ki18n
+, kidentitymanagement
+, kpimtextedit
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "kcalutils";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    grantlee
+    kcalcore
+    kconfig
+    kcoreaddons
+    kdelibs4support
+    kdoctools
+    ki18n
+    kidentitymanagement
+    kpimtextedit
+    libical
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix b/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
new file mode 100644
index 000000000000..61767dbd3ce2
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kcontacts.nix
@@ -0,0 +1,25 @@
+{ extra-cmake-modules
+, kcodecs
+, kconfig
+, kcoreaddons
+, kdeApp
+, ki18n
+, lib
+}:
+
+kdeApp {
+  name = "kcontacts";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcodecs
+    kconfig
+    kcoreaddons
+    ki18n
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim-apps-libs.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim-apps-libs.nix
new file mode 100644
index 000000000000..b0eac945f849
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim-apps-libs.nix
@@ -0,0 +1,63 @@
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
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepim.nix b/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
new file mode 100644
index 000000000000..c5daf42d8bf0
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepim.nix
@@ -0,0 +1,119 @@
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
+, kdepimlibs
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
+    license = with lib.licenses; [ lgpl2 ];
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
+  cmakeFlags = [ "-DQTWEBENGINE_EXPERIMENTAL_OPTION=True" ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix b/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
new file mode 100644
index 000000000000..95657ee1fee0
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdepimlibs.nix
@@ -0,0 +1,52 @@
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
+    qt5.qtwebengine
+  ];
+  cmakeFlags = [ "-DQTWEBENGINE_EXPERIMENTAL_OPTION=True" ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kdgantt2.nix b/pkgs/desktops/kde-5/applications-16.04/kdgantt2.nix
new file mode 100644
index 000000000000..d056450372c8
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kdgantt2.nix
@@ -0,0 +1,19 @@
+{ extra-cmake-modules
+, kdeApp
+, ki18n
+, lib
+}:
+
+kdeApp {
+  name = "kdgantt2";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    ki18n
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kholidays.nix b/pkgs/desktops/kde-5/applications-16.04/kholidays.nix
new file mode 100644
index 000000000000..4e897a9d7b61
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kholidays.nix
@@ -0,0 +1,15 @@
+{ extra-cmake-modules
+, kdeApp
+, lib
+}:
+
+kdeApp {
+  name = "kholidays";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kidentitymanagement.nix b/pkgs/desktops/kde-5/applications-16.04/kidentitymanagement.nix
new file mode 100644
index 000000000000..a50e741db633
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kidentitymanagement.nix
@@ -0,0 +1,31 @@
+{ extra-cmake-modules
+, kcompletion
+, kcoreaddons
+, kdeApp
+, kemoticons
+, kio
+, kpimtextedit
+, ktextwidgets
+, kxmlgui
+, lib
+}:
+
+kdeApp {
+  name = "kidentitymanagement";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcompletion
+    kcoreaddons
+    kemoticons
+    kio
+    kpimtextedit
+    ktextwidgets
+    kxmlgui
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kimap.nix b/pkgs/desktops/kde-5/applications-16.04/kimap.nix
new file mode 100644
index 000000000000..23343589f692
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kimap.nix
@@ -0,0 +1,27 @@
+{ cyrus_sasl
+, extra-cmake-modules
+, kcoreaddons
+, kdeApp
+, ki18n
+, kio
+, kmime
+, lib
+}:
+
+kdeApp {
+  name = "kimap";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    cyrus_sasl
+    kcoreaddons
+    ki18n
+    kio
+    kmime
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kldap.nix b/pkgs/desktops/kde-5/applications-16.04/kldap.nix
new file mode 100644
index 000000000000..f427fbf44b44
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kldap.nix
@@ -0,0 +1,25 @@
+{ cyrus_sasl
+, extra-cmake-modules
+, kcompletion
+, kdeApp
+, ki18n
+, lib
+, openldap
+}:
+
+kdeApp {
+  name = "kldap";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    cyrus_sasl
+    kcompletion
+    ki18n
+    openldap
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmbox.nix b/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
new file mode 100644
index 000000000000..d52811a28982
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kmbox.nix
@@ -0,0 +1,19 @@
+{ extra-cmake-modules
+, kdeApp
+, kmime
+, lib
+}:
+
+kdeApp {
+  name = "kmbox";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kmime
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kmime.nix b/pkgs/desktops/kde-5/applications-16.04/kmime.nix
new file mode 100644
index 000000000000..04db4127882a
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kmime.nix
@@ -0,0 +1,21 @@
+{ extra-cmake-modules
+, kcodecs
+, kdeApp
+, ki18n
+, lib
+}:
+
+kdeApp {
+  name = "kmime";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcodecs
+    ki18n
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kontactinterface.nix b/pkgs/desktops/kde-5/applications-16.04/kontactinterface.nix
new file mode 100644
index 000000000000..d4738cfab272
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kontactinterface.nix
@@ -0,0 +1,29 @@
+{ extra-cmake-modules
+, kcoreaddons
+, kdeApp
+, ki18n
+, kiconthemes
+, kparts
+, kwindowsystem
+, kxmlgui
+, lib
+}:
+
+kdeApp {
+  name = "kontactinterface";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcoreaddons
+    ki18n
+    kiconthemes
+    kparts
+    kwindowsystem
+    kxmlgui
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix b/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
new file mode 100644
index 000000000000..2620c14eaea6
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/kpimtextedit.nix
@@ -0,0 +1,31 @@
+{ extra-cmake-modules
+, grantlee
+, kcoreaddons
+, kdeApp
+, kdesignerplugin
+, kemoticons
+, kio
+, ktextwidgets
+, lib
+, sonnet
+}:
+
+kdeApp {
+  name = "kpimtextedit";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    grantlee
+    kcoreaddons
+    kdesignerplugin
+    kemoticons
+    kio
+    ktextwidgets
+    sonnet
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/ktnef.nix b/pkgs/desktops/kde-5/applications-16.04/ktnef.nix
new file mode 100644
index 000000000000..a0a43bb0e0c2
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/ktnef.nix
@@ -0,0 +1,29 @@
+{ extra-cmake-modules
+, kcalcore
+, kcalutils
+, kcontacts
+, kdeApp
+, kdelibs4support
+, kdoctools
+, lib
+, libical
+}:
+
+kdeApp {
+  name = "ktnef";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kcalcore
+    kcalutils
+    kcontacts
+    kdelibs4support
+    kdoctools
+    libical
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
diff --git a/pkgs/desktops/kde-5/applications-16.04/libkleo.nix b/pkgs/desktops/kde-5/applications-16.04/libkleo.nix
new file mode 100644
index 000000000000..955636c67dcd
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/libkleo.nix
@@ -0,0 +1,35 @@
+{ extra-cmake-modules
+, gpgmepp
+, kcompletion
+, kconfig
+, kcoreaddons
+, kdeApp
+, ki18n
+, kpimtextedit
+, ktextwidgets
+, kwidgetsaddons
+, kwindowsystem
+, lib
+}:
+
+kdeApp {
+  name = "libkleo";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    gpgmepp
+    kcompletion
+    kconfig
+    kcoreaddons
+    ki18n
+    kpimtextedit
+    ktextwidgets
+    kwidgetsaddons
+    kwindowsystem
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/libksieve.nix b/pkgs/desktops/kde-5/applications-16.04/libksieve.nix
new file mode 100644
index 000000000000..0ef1705b25ec
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/libksieve.nix
@@ -0,0 +1,70 @@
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
+, solid
+, qt5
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
+    solid
+    qt5.qtwebengine
+  ];
+  cmakeFlags = [ "-DQTWEBENGINE_EXPERIMENTAL_OPTION=True" ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/mailcommon.nix b/pkgs/desktops/kde-5/applications-16.04/mailcommon.nix
new file mode 100644
index 000000000000..751effd9a60a
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/mailcommon.nix
@@ -0,0 +1,73 @@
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
index 000000000000..32cd76c6ba2f
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/messagelib.nix
@@ -0,0 +1,84 @@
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
+  ];
+  cmakeFlags = [ "-DQTWEBENGINE_EXPERIMENTAL_OPTION=True" ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/pimcommon.nix b/pkgs/desktops/kde-5/applications-16.04/pimcommon.nix
new file mode 100644
index 000000000000..290689a2dbed
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/pimcommon.nix
@@ -0,0 +1,60 @@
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
+, qt55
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
+    solid
+  ];
+}
diff --git a/pkgs/desktops/kde-5/applications-16.04/syndication.nix b/pkgs/desktops/kde-5/applications-16.04/syndication.nix
new file mode 100644
index 000000000000..49a5947c36a5
--- /dev/null
+++ b/pkgs/desktops/kde-5/applications-16.04/syndication.nix
@@ -0,0 +1,19 @@
+{ extra-cmake-modules
+, kdeApp
+, kio
+, lib
+}:
+
+kdeApp {
+  name = "syndication";
+  meta = {
+    license = with lib.licenses; [ lgpl2 ];
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kio
+  ];
+}
