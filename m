From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] qt5.qtwebengine: Prevent falsely succeeding build
Date: Mon, 07 May 2018 22:50:57 +0000
Message-ID: <40149.patch.4214455a8842@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149/commits/4214455a884264000912619b2c36416b7bba7cb1
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents the build falsely succeeding, despite generating no files.
See e.g. https://hydra.nixos.org/build/73282535
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index e798d529ce1b..0637c323f62b 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -176,6 +176,12 @@ EOF
     Prefix = ..
     EOF
     paxmark m $out/libexec/QtWebEngineProcess
+  '' + ''
+    # Sometimes the darwin build succeeds, even though nothing was actually built
+    if [ ! -f "$out/lib/libQt5WebEngine${stdenv.hostPlatform.extensions.sharedLibrary}" ]; then
+      echo "Build did not produce expected output libQt5WebEngine.{so,dylib,..}"
+      exit 1;
+    fi
   '';
 
   meta = with lib; {
