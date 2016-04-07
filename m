From: "Silvio Frischknecht" <github@lupux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] qtwayland: init at 5.5
Date: Thu, 07 Apr 2016 15:28:08 +0000
Message-ID: <14517.patch.ae1958721776@nixpkgs.nixlore.dev>
In-Reply-To: <14517@nixpkgs.nixlore.dev>
References: <14517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14517/commits/ae19587217768547496bbf5d6004a275555313a2
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.5/default.nix   | 2 +-
 pkgs/development/libraries/qt-5/5.5/qtwayland.nix | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.5/qtwayland.nix

diff --git a/pkgs/development/libraries/qt-5/5.5/default.nix b/pkgs/development/libraries/qt-5/5.5/default.nix
index 9b1324d11373..b611d7ef668a 100644
--- a/pkgs/development/libraries/qt-5/5.5/default.nix
+++ b/pkgs/development/libraries/qt-5/5.5/default.nix
@@ -91,7 +91,7 @@ let
       qtsvg = callPackage ./qtsvg.nix {};
       qttools = callPackage ./qttools.nix {};
       qttranslations = callPackage ./qttranslations.nix {};
-      /* qtwayland = not packaged */
+      qtwayland = callPackage ./qtwayland.nix {};
       /* qtwebchannel = not packaged */
       /* qtwebengine = not packaged */
       qtwebkit = callPackage ./qtwebkit {};
diff --git a/pkgs/development/libraries/qt-5/5.5/qtwayland.nix b/pkgs/development/libraries/qt-5/5.5/qtwayland.nix
new file mode 100644
index 000000000000..84fc73163ee2
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.5/qtwayland.nix
@@ -0,0 +1,7 @@
+{ qtSubmodule, qtbase, wayland, libxkbcommon, pkgconfig }:
+
+qtSubmodule {
+  name = "qtwayland";
+  qtInputs = [ qtbase ];
+  buildInputs = [ wayland libxkbcommon pkgconfig ];
+}
