From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] qt6.qtcharts: add optional dependency
Date: Sun, 09 Aug 2026 12:12:11 +0000
Message-ID: <550761.patch.92fe1a14c0ea@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/92fe1a14c0ea8209d3ecb96fd89cbcdc220f491f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121211.qz4AYpMs-p5Nr_Ast3oPs2QzTP3JxeExhCD6c-xqdq0@z>

---
 pkgs/development/libraries/qt-6/modules/qtcharts.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtcharts.nix b/pkgs/development/libraries/qt-6/modules/qtcharts.nix
index 8701933d9bd9..ad57ec484282 100644
--- a/pkgs/development/libraries/qt-6/modules/qtcharts.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtcharts.nix
@@ -2,6 +2,7 @@
   qtModule,
   qtbase,
   qtdeclarative,
+  qtmultimedia,
 }:
 
 qtModule {
@@ -9,5 +10,6 @@ qtModule {
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
+    qtmultimedia
   ];
 }
