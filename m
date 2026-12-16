From: "rtk" <r@faretek.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-thumbnailer-apk: init at 2.0
Date: Wed, 16 Dec 2026 21:24:22 +0000
Message-ID: <603413.patch.774d141b8a44@nixpkgs.nixlore.dev>
In-Reply-To: <603413@nixpkgs.nixlore.dev>
References: <603413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603413/commits/774d141b8a44b3151200b7509cb93724736d413d
X-GitHub-Login: faretek1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216212422.S6DlPrd1k_SWGg2cTm78gylHBM-ZxsilfQlx-PlinUE@z>

---
 maintainers/maintainer-list.nix               |  6 +++
 .../kd/kde-thumbnailer-apk/package.nix        | 46 +++++++++++++++++++
 2 files changed, 52 insertions(+)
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
index 000000000000..b5d73e8127df
--- /dev/null
+++ b/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix
@@ -0,0 +1,46 @@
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
+  src = fetchFromGitHub {
+    owner = "z3ntu";
+    repo = "kde-thumbnailer-apk";
+    rev = "v${version}";
+    hash = "sha256-ANh9K6NLN261ByAays4Oh2CC7vnf/qLoLf9VlEENLv4=";
+  };
+
+  dontWrapQtApps = true;
+  strictDeps = true;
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
