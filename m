From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] kaccounts-providers: init
Date: Tue, 08 Oct 2019 15:30:32 +0000
Message-ID: <70754.patch.e20e194c4858@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/e20e194c4858a959113ea7d6c25a011dc816aafc
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add kaccounts-providers from KDE applications in order to enable online accounts integration in the future
---
 pkgs/applications/kde/default.nix             |  1 +
 pkgs/applications/kde/kaccounts-providers.nix | 53 +++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/kde/kaccounts-providers.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index fbe78b315ddc..3735d149ba53 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -87,6 +87,7 @@ let
       incidenceeditor = callPackage ./incidenceeditor.nix {};
       k3b = callPackage ./k3b.nix {};
       kaddressbook = callPackage ./kaddressbook.nix {};
+      kaccounts-providers = callPackage ./kaccounts-providers.nix {};
       kaccounts-integration = callPackage ./kaccounts-integration.nix {};
       kalarm = callPackage ./kalarm.nix {};
       kalarmcal = callPackage ./kalarmcal.nix {};
diff --git a/pkgs/applications/kde/kaccounts-providers.nix b/pkgs/applications/kde/kaccounts-providers.nix
new file mode 100644
index 000000000000..84eb6ecae3f2
--- /dev/null
+++ b/pkgs/applications/kde/kaccounts-providers.nix
@@ -0,0 +1,53 @@
+{
+  mkDerivation,
+  stdenv,
+  extra-cmake-modules,
+  kaccounts-integration,
+  intltool,
+  accounts-qt,
+  signond,
+  signon-plugin-oauth2,
+  libaccounts-glib,
+  kconfigwidgets,
+  kiconthemes,
+  kdeclarative,
+  qtdeclarative,
+  kdoctools,
+  kio
+}:
+
+mkDerivation {
+
+  name = "kaccounts-providers";
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    intltool
+  ];
+
+  buildInputs = [
+    kaccounts-integration
+    accounts-qt
+    signond
+    signon-plugin-oauth2
+    libaccounts-glib
+    kconfigwidgets
+    kiconthemes
+    qtdeclarative
+    kdoctools
+    kio
+    kdeclarative
+  ];
+
+  meta = with stdenv.lib; {
+    description = "KDE providers for integration with online services and sites";
+    homepage = https://github.com/KDE/kaccounts-providers;
+    platforms = platforms.linux;
+
+    license = with licenses; [
+      gpl2
+    ];
+    maintainers = [ maintainers.konstantsky ];
+  };
+
+}
