From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] qt6.qtquick3d: add optional dependency
Date: Sun, 09 Aug 2026 12:12:13 +0000
Message-ID: <550761.patch.fdf395cb4951@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/fdf395cb4951230aa5f47a11c1e44074a8164eb7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121213.mtrpvfbsLrbeBEjw4NeENuZ1V3swnaFSxJZ3x4HWRYs@z>

---
 pkgs/development/libraries/qt-6/modules/qtquick3d.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index 40b95dfb9588..4c799cfd563d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -2,6 +2,7 @@
   qtModule,
   qtbase,
   qtdeclarative,
+  qtquicktimeline,
   openssl,
 }:
 
@@ -10,6 +11,7 @@ qtModule {
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
+    qtquicktimeline
   ];
   buildInputs = [ openssl ];
 }
