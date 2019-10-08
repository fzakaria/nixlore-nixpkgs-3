From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] signon-kwallet-extension: init
Date: Tue, 08 Oct 2019 15:30:34 +0000
Message-ID: <70754.patch.70a76f4a95db@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/70a76f4a95dbf5cdf1a12f1295087c6403ee7f28
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add signon-kwallet-extension from KDE applications in order to secure signon information
---
 pkgs/applications/kde/default.nix             |  1 +
 .../kde/signon-kwallet-extension.nix          | 47 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/kde/signon-kwallet-extension.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 3735d149ba53..105a632b5c24 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -180,6 +180,7 @@ let
       pim-sieve-editor = callPackage ./pim-sieve-editor.nix {};
       print-manager = callPackage ./print-manager.nix {};
       rocs = callPackage ./rocs.nix {};
+      signon-kwallet-extension = callPackage ./signon-kwallet-extension.nix {};
       spectacle = callPackage ./spectacle.nix {};
       yakuake = callPackage ./yakuake.nix {};
       # Okteta was removed from kde applications and will now be released independently
diff --git a/pkgs/applications/kde/signon-kwallet-extension.nix b/pkgs/applications/kde/signon-kwallet-extension.nix
new file mode 100644
index 000000000000..b5580e4f8709
--- /dev/null
+++ b/pkgs/applications/kde/signon-kwallet-extension.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  mkDerivation,
+  extra-cmake-modules,
+  symlinkJoin,
+  kwallet,
+  signond
+}:
+
+mkDerivation rec {
+
+  name = "signon-kwallet-extension";
+
+  preConfigure = ''
+    # mock signond plugins dir
+    substituteInPlace cmake/modules/FindSignOnExtension.cmake --replace \
+      'set(SIGNONEXTENSION_PLUGINDIR ''${_pkgconfig_invoke_result})' \
+      'set(SIGNONEXTENSION_PLUGINDIR lib/signon/extensions)'
+  '';
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    kwallet
+    signond
+  ];
+
+  extension = symlinkJoin {
+    name = "kwallet-extension";
+    paths = [ signond ];
+  };
+
+  meta = with stdenv.lib; {
+    description = "KWallet integration for signon framework";
+    homepage = https://github.com/KDE/signon-kwallet-extension;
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
