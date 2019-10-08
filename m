From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] kaccounts-integration: init
Date: Tue, 08 Oct 2019 15:30:31 +0000
Message-ID: <70754.patch.4c43c844dae4@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/4c43c844dae42fda9b3267446dbfb4e44d05018b
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add kaccounts-integration package from KDE applications in order to enable online accounts integration
---
 pkgs/applications/kde/default.nix             |  1 +
 .../kde/kaccounts-integration.nix             | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/kde/kaccounts-integration.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 60df1f899ded..fbe78b315ddc 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -87,6 +87,7 @@ let
       incidenceeditor = callPackage ./incidenceeditor.nix {};
       k3b = callPackage ./k3b.nix {};
       kaddressbook = callPackage ./kaddressbook.nix {};
+      kaccounts-integration = callPackage ./kaccounts-integration.nix {};
       kalarm = callPackage ./kalarm.nix {};
       kalarmcal = callPackage ./kalarmcal.nix {};
       kate = callPackage ./kate.nix {};
diff --git a/pkgs/applications/kde/kaccounts-integration.nix b/pkgs/applications/kde/kaccounts-integration.nix
new file mode 100644
index 000000000000..40844ad6beaa
--- /dev/null
+++ b/pkgs/applications/kde/kaccounts-integration.nix
@@ -0,0 +1,45 @@
+{
+  mkDerivation,
+  stdenv,
+  extra-cmake-modules,
+  kcmutils,
+  kdoctools,
+  libaccounts-glib,
+  accounts-qt,
+  signond,
+  signon-plugin-oauth2,
+  signon-ui
+}:
+
+mkDerivation {
+
+  name = "kaccounts-integration";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    kcmutils
+    libaccounts-glib
+    accounts-qt
+    signond
+    signon-plugin-oauth2
+    signon-ui
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Small system to administer web accounts for the sites and services across the KDE desktop";
+    homepage = https://github.com/KDE/kaccounts-integration;
+    platforms = platforms.linux;
+
+    license = with licenses; [
+      gpl2
+      lgpl2.1
+    ];
+
+    maintainers = [ maintainers.konstantsky ];
+  };
+
+}
