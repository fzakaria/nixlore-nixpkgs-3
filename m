From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] qt5.qtwebengine: Fix darwin build
Date: Mon, 07 May 2018 22:50:59 +0000
Message-ID: <40149.patch.161a9ccf89a8@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149/commits/161a9ccf89a8c09e9dc353d046aa4267bce2765e
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed with the following error before:

```
Could not resolve SDK product version for 'macosx'.
Building Qt WebEngine requires a macOS SDK version of 10.11 or newer.
Current version is .
QtWebEngine will not be built.
```
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 5a6de4cf936f..c8006ff99b51 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -25,8 +25,8 @@ qtModule {
   name = "qtwebengine";
   qtInputs = [ qtdeclarative qtquickcontrols qtlocation qtwebchannel ];
   nativeBuildInputs = [
-    bison coreutils flex git gperf ninja pkgconfig python2 which gn xcbuild
-  ];
+    bison coreutils flex git gperf ninja pkgconfig python2 which gn
+  ] ++ optional stdenv.isDarwin xcbuild;
   dontUseXcbuild = true;
   doCheck = true;
   outputs = [ "bin" "dev" "out" ];
