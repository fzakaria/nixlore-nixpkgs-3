From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] qt6.qtwebengine: build html5lib for the build platform
Date: Sun, 09 Aug 2026 12:12:25 +0000
Message-ID: <550761.patch.839b2af31adb@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/839b2af31adbf2c4ea97ee0fcba5f57a678672f0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python3 that runs during the build has to come from pkgsBuildBuild.

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 .../development/libraries/qt-6/modules/qtwebengine/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 146af000f2cb..a725404d487c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -69,6 +69,7 @@
   bootstrap_cmds,
   cctools,
   xcbuild,
+  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -86,7 +87,7 @@ qtModule {
     flex
     gperf
     ninja
-    (python3.withPackages (ps: with ps; [ html5lib ]))
+    (pkgsBuildBuild.python3.withPackages (ps: with ps; [ html5lib ]))
     which
     gn
     nodejs
