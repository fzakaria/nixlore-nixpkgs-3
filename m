From: "Christian Poveda" <git@christianpoveda.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megasync: add -fpermissive to QMAKE_CXXFLAGS
Date: Sun, 23 Feb 2020 00:52:36 +0000
Message-ID: <80850.patch.0dc3aed68161@nixpkgs.nixlore.dev>
In-Reply-To: <80850@nixpkgs.nixlore.dev>
References: <80850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80850/commits/0dc3aed681612d2ce6e110933d23920c4083d4b5
X-GitHub-Login: pvdrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index 6e51e3cda762..144c1950498d 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -109,7 +109,7 @@ mkDerivation rec {
     qmake CONFIG+="release" MEGA.pro
     pushd MEGASync
       lrelease MEGASync.pro
-      DESKTOP_DESTDIR="$out" qmake PREFIX="$out" -o Makefile MEGASync.pro CONFIG+=release
+      DESKTOP_DESTDIR="$out" qmake PREFIX="$out" "QMAKE_CXXFLAGS += -fpermissive" -o Makefile MEGASync.pro CONFIG+=release
     popd
   '';
 
