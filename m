From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gnomeExtensions.xrdesktop: init at 3.34.0-xrdesktop-0.14.0
Date: Fri, 27 Mar 2020 20:48:56 +0000
Message-ID: <83527.patch.646dfdaf688b@nixpkgs.nixlore.dev>
In-Reply-To: <83527@nixpkgs.nixlore.dev>
References: <83527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83527/commits/646dfdaf688bc61c0f646cea98f9220c0308cb14
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/extensions/xrdesktop/default.nix  | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/xrdesktop/default.nix

diff --git a/pkgs/desktops/gnome-3/extensions/xrdesktop/default.nix b/pkgs/desktops/gnome-3/extensions/xrdesktop/default.nix
new file mode 100644
index 000000000000..15b8e336e993
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/xrdesktop/default.nix
@@ -0,0 +1,28 @@
+{ fetchgit
+, stdenv
+, meson
+, ninja
+, cmake
+, pkgconfig
+, gobject-introspection
+, xrdesktop
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-xrdesktop";
+  version = "3.34.0-xrdesktop-${xrdesktop.version}"; # TODO: use major.minor.0 from gnome-shell ?
+
+  src = fetchgit {
+    url = "https://gitlab.freedesktop.org/xrdesktop/gnome-shell-extension-xrdesktop.git";
+    rev = version;
+    sha256 = "18gyhq1lpg5kxljb9wa3xkikrpfqfsiy7lzlxk93f23xbx8gqkwp";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    pkgconfig
+    gobject-introspection
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8afbb853799..22668ad13809 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24262,6 +24262,7 @@ in
     topicons-plus = callPackage ../desktops/gnome-3/extensions/topicons-plus { };
     window-corner-preview = callPackage ../desktops/gnome-3/extensions/window-corner-preview { };
     workspace-matrix = callPackage ../desktops/gnome-3/extensions/workspace-matrix { };
+    xrdesktop = callPackage ../desktops/gnome-3/extensions/xrdesktop { };
 
     nohotcorner = throw "gnomeExtensions.nohotcorner removed since 2019-10-09: Since 3.34, it is a part of GNOME Shell configurable through GNOME Tweaks.";
     mediaplayer = throw "gnomeExtensions.mediaplayer deprecated since 2019-09-23: retired upstream https://github.com/JasonLG1979/gnome-shell-extensions-mediaplayer/blob/master/README.md";
