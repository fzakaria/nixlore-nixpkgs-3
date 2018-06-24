From: "Thorsten Weber" <cpt.chaos83@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassxc: fix build
Date: Sun, 24 Jun 2018 17:38:26 +0000
Message-ID: <42532.patch.3db3cfe4bd63@nixpkgs.nixlore.dev>
In-Reply-To: <42532@nixpkgs.nixlore.dev>
References: <42532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42532/commits/3db3cfe4bd63466fba231ef2c11c33d3d28e54f7
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/keepassxreboot/keepassxc/commit/3bbc6ac0e6298d27bfe0c41999460cafda8edf18#diff-c6ef17e5536e3e1f6bfb1545fa1fb2dc
---
 pkgs/applications/misc/keepassx/community.nix         |  5 ++++-
 .../misc/keepassx/keepassxc-qt-5.11.patch             | 11 +++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/keepassx/keepassxc-qt-5.11.patch

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index 6b37f9b9145d..a30a5cd84a3f 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -47,7 +47,10 @@ stdenv.mkDerivation rec {
       --replace "/usr/local/share/man" "../share/man"
   '';
   NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-rpath ${libargon2}/lib";
-  patches = [ ./darwin.patch ];
+  patches = [ 
+    ./darwin.patch
+    ./keepassxc-qt-5.11.patch
+  ];
 
   cmakeFlags = [
     "-DKEEPASSXC_BUILD_TYPE=Release"
diff --git a/pkgs/applications/misc/keepassx/keepassxc-qt-5.11.patch b/pkgs/applications/misc/keepassx/keepassxc-qt-5.11.patch
new file mode 100644
index 000000000000..734e950097b8
--- /dev/null
+++ b/pkgs/applications/misc/keepassx/keepassxc-qt-5.11.patch
@@ -0,0 +1,11 @@
+fixes build with qt 5.11
+--- a/src/gui/entry/EditEntryWidget.cpp
++++ b/src/gui/entry/EditEntryWidget.cpp
+@@ -31,6 +31,7 @@
+ #include <QTemporaryFile>
+ #include <QMimeData>
+ #include <QEvent>
+ #include <QColorDialog>
++#include <QButtonGroup>
+
+ #include "autotype/AutoType.h"
