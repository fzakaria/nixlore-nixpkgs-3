From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepin.dde-qt-dbus-factory: qmake already enables parallel building
Date: Wed, 27 May 2020 02:51:52 +0000
Message-ID: <89002.patch.f5d6270c780e@nixpkgs.nixlore.dev>
In-Reply-To: <89002@nixpkgs.nixlore.dev>
References: <89002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89002/commits/f5d6270c780e99ba5dde66bbcccc332ecabf3294
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix b/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
index f6006232258d..9c38cfebb9a0 100644
--- a/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
+++ b/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
@@ -33,8 +33,6 @@ stdenv.mkDerivation rec {
     "QMAKE_PKGCONFIG_PREFIX=${placeholder "out"}"
   ];
 
-  enableParallelBuilding = true;
-
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
   meta = with stdenv.lib; {
