From: "Ellis Whitehead" <ellis@ellisw.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix so that QSettings looks in /run/current-system/sw/etc/xdg instead of /etc/xdg for global config files.
Date: Tue, 14 Oct 2014 19:00:50 +0000
Message-ID: <4526.patch.85b855f58a9d@nixpkgs.nixlore.dev>
In-Reply-To: <4526@nixpkgs.nixlore.dev>
References: <4526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4526/commits/85b855f58a9d73ac62aa67460a6788b2a82eb6a9
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is neccessary due to an acknowledged deficiency in QSettings
(https://bugreports.qt-project.org/browse/QTBUG-34919)
---
 pkgs/development/libraries/qt-4.x/4.8/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index 1679b4953e77..4d0fea87300e 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation rec {
       -demosdir $out/share/doc/${name}/demos
       -datadir $out/share/${name}
       -translationdir $out/share/${name}/translations
+      -sysconfdir /run/current-system/sw/etc/xdg
     "
   '' + optionalString stdenv.isDarwin ''
     export CXX=clang++
