From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] ktp-accounts-kcm: init
Date: Tue, 08 Oct 2019 15:30:35 +0000
Message-ID: <70754.patch.129199c9dbcb@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/129199c9dbcb99570458706b1b6b286db830d26e
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ktp-accounts-kcm from KDE applications in order to enable KDE online accounts integration
---
 pkgs/applications/kde/default.nix          |  1 +
 pkgs/applications/kde/ktp-accounts-kcm.nix | 50 ++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/kde/ktp-accounts-kcm.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 105a632b5c24..1fd2e1980812 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -144,6 +144,7 @@ let
       kpat = callPackage ./kpat.nix {};
       kpimtextedit = callPackage ./kpimtextedit.nix {};
       ksmtp = callPackage ./ksmtp {};
+      ktp-accounts-kcm = callPackage ./ktp-accounts-kcm.nix {};
       kqtquickcharts = callPackage ./kqtquickcharts.nix {};
       kpkpass = callPackage ./kpkpass.nix {};
       krdc = callPackage ./krdc.nix {};
diff --git a/pkgs/applications/kde/ktp-accounts-kcm.nix b/pkgs/applications/kde/ktp-accounts-kcm.nix
new file mode 100644
index 000000000000..4f9d906da2ff
--- /dev/null
+++ b/pkgs/applications/kde/ktp-accounts-kcm.nix
@@ -0,0 +1,50 @@
+{
+  mkDerivation,
+  stdenv,
+  extra-cmake-modules,
+  kcmutils,
+  kdoctools,
+  kaccounts-integration,
+  kaccounts-providers,
+  accounts-qt,
+  signond,
+  signon-plugin-oauth2,
+  libaccounts-glib,
+  intltool,
+  telepathy
+}:
+
+mkDerivation {
+
+  name = "ktp-accounts-kcm";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    kdoctools
+    kcmutils
+    telepathy
+    kaccounts-integration
+    kaccounts-providers
+    accounts-qt
+    signond
+    signon-plugin-oauth2
+    libaccounts-glib
+    intltool
+  ];
+
+  meta = with stdenv.lib; {
+    description = "KDE providers for integration with online services and sites.";
+    homepage = https://github.com/KDE/kaccounts-providers;
+    platforms = platforms.linux;
+
+    license = with licenses; [
+      gpl2
+    ];
+
+    maintainers = [ maintainers.konstantsky ];
+  };
+
+}
