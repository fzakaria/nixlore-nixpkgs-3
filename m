From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkly: 0.5.49 -> 0.6.4
Date: Wed, 30 Dec 2026 01:37:39 +0000
Message-ID: <609234.patch.287fe0956e6c@nixpkgs.nixlore.dev>
In-Reply-To: <609234@nixpkgs.nixlore.dev>
References: <609234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609234/commits/287fe0956e6cb3c97038edc6c7cb542405db5f6d
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkly/package.nix | 35 +++++++++++++++++-------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/da/darkly/package.nix b/pkgs/by-name/da/darkly/package.nix
index e9df45c9cb0b..298a3e92c025 100644
--- a/pkgs/by-name/da/darkly/package.nix
+++ b/pkgs/by-name/da/darkly/package.nix
@@ -7,16 +7,17 @@
   kdePackages,
   qt6,
   gitUpdater,
+  withKwinEffect ? false, # for floating titlebar on plasma
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "darkly";
-  version = "0.5.49";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "Bali10050";
     repo = "Darkly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MhoH+6MyBIA1VW68KhXaXxNsGoZf46aUpjBgXTfx+l0=";
+    hash = "sha256-onvfZnApohdVzPUNihaSodby/3EXLmN341+1gZw8X+M=";
   };
 
   nativeBuildInputs = [
@@ -26,23 +27,27 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.extra-cmake-modules
   ];
 
-  buildInputs = with kdePackages; [
-    qtbase
-    kconfig
-    kcoreaddons
-    kcmutils
-    kguiaddons
-    ki18n
-    kiconthemes
-    kwindowsystem
-    kcolorscheme
-    kdecoration
-    kirigami
-  ];
+  buildInputs =
+    with kdePackages;
+    [
+      qtbase
+      kconfig
+      kcoreaddons
+      kcmutils
+      kguiaddons
+      ki18n
+      kiconthemes
+      kwindowsystem
+      kcolorscheme
+      kdecoration
+      kirigami
+    ]
+    ++ lib.optional withKwinEffect kdePackages.kwin;
 
   cmakeFlags = [
     "-DBUILD_QT5=OFF"
     "-DBUILD_QT6=ON"
+    "-DWITH_KWIN_EFFECT=${if withKwinEffect then "ON" else "OFF"}"
   ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
