From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] kio-gdrive: init at 1.2.7
Date: Tue, 08 Oct 2019 15:30:36 +0000
Message-ID: <70754.patch.7a215f61da21@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/7a215f61da21456d186164833239d3df34c8f591
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add google drive integration for KDE
---
 pkgs/applications/misc/kio-gdrive/default.nix | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/misc/kio-gdrive/default.nix

diff --git a/pkgs/applications/misc/kio-gdrive/default.nix b/pkgs/applications/misc/kio-gdrive/default.nix
new file mode 100644
index 000000000000..72e8be216599
--- /dev/null
+++ b/pkgs/applications/misc/kio-gdrive/default.nix
@@ -0,0 +1,69 @@
+{
+  mkDerivation,
+  stdenv,
+  fetchurl,
+  extra-cmake-modules,
+  kdoctools,
+  shared-mime-info,
+  libkgapi,
+  accounts-qt,
+  kaccounts-integration,
+  kaccounts-providers,
+  intltool,
+  kcontacts,
+  kio,
+  kcalendarcore,
+  qtkeychain,
+  signon-ui,
+  signond,
+  libaccounts-glib,
+  libsecret
+}:
+
+stdenv.mkDerivation rec {
+
+  name = "kio-gdrive";
+
+  version = "1.2.7";
+  src = fetchurl {
+    url = "mirror://kde/stable/kio-gdrive/${version}/src/kio-gdrive-${version}.tar.xz";
+    sha256 = "1b59e4d9940deb290cc4d7441d4ae8762ccb1de8d14dbd0bdbd3bc9a5fc266a4";
+    name = "kio-gdrive-${version}.tar.xz";
+  };
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    shared-mime-info
+    libsecret
+    libaccounts-glib
+  ];
+
+  buildInputs = [
+    libkgapi
+    kaccounts-integration
+    kaccounts-providers
+    accounts-qt
+    intltool
+    kcontacts
+    qtkeychain
+    kio
+    signon-ui
+    signond
+    kcalendarcore
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A KIO slave that enables KIO-aware applications to access and edit Google Drive files on the cloud";
+    homepage = https://community.kde.org/KIO_GDrive;
+    platforms = platforms.linux;
+
+    license = with licenses; [
+      gpl2
+      gpl3
+    ];
+
+    maintainers = [ maintainers.konstantsky ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08aac8459209..dfceb97f2e77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20221,6 +20221,11 @@ in
 
   kid3 = libsForQt5.callPackage ../applications/audio/kid3 { };
 
+  kio-gdrive = libsForQt5.callPackage ../applications/misc/kio-gdrive {
+    inherit (kdeApplications) libkgapi kaccounts-integration kaccounts-providers;
+    inherit (kdeFrameworks) kcalendarcore;
+  };
+
   kile = libsForQt5.callPackage ../applications/editors/kile { };
 
   kino = callPackage ../applications/video/kino {
