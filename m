From: "rtk" <r@faretek.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-thumbnailer-apk: init at 2.0
Date: Wed, 16 Dec 2026 21:24:22 +0000
Message-ID: <603413.patch.659952712d35@nixpkgs.nixlore.dev>
In-Reply-To: <603413@nixpkgs.nixlore.dev>
References: <603413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603413/commits/659952712d35f327137574594856f9d2dc3cd099
X-GitHub-Login: faretek1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216212422.Mw0ybnK30tvXGLg-e6F4MsmllAA5SuL006U3SOrzSY4@z>

---
 maintainers/maintainer-list.nix               |  6 +++
 .../kd/kde-thumbnailer-apk/package.nix        | 48 +++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/kd/kde-thumbnailer-apk/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8b8b358532f..c0636d3cc10c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9449,6 +9449,12 @@
     githubId = 8073;
     name = "Francois-Rene Rideau";
   };
+  faretek = {
+    email = "r@faretek.dev";
+    github = "faretek1";
+    githubId = 107722825;
+    name = "faretek";
+  };
   farnoy = {
     email = "jakub@okonski.org";
     github = "farnoy";
diff --git a/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix b/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix
new file mode 100644
index 000000000000..5b78c8c6e856
--- /dev/null
+++ b/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kdePackages,
+  libzip,
+  shared-mime-info,
+  cmake,
+}:
+stdenv.mkDerivation rec {
+  name = "kde-thumbnailer-apk";
+  version = "2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "z3ntu";
+    repo = "kde-thumbnailer-apk";
+    rev = "v${version}";
+    hash = "sha256-ANh9K6NLN261ByAays4Oh2CC7vnf/qLoLf9VlEENLv4=";
+  };
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+    shared-mime-info
+  ];
+
+  buildInputs = [
+    kdePackages.kio
+    libzip
+  ];
+
+  meta = {
+    description = "Preview image generator plugin for Android Application Package files";
+    homepage = "https://github.com/z3ntu/kde-thumbnailer-apk";
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Only
+        gpl3Only
+        gpl3Plus
+      ]; # LicenseRef-KDE-Accepted-GPL
+    maintainers = with lib.maintainers; [ faretek ];
+  };
+}
