From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] qt6.qtremoteobjects: add optional dependencies
Date: Sun, 09 Aug 2026 12:12:16 +0000
Message-ID: <550761.patch.8a103b52b8c6@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/8a103b52b8c60a0ee15622c6fe744b925539d57f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121216.kGLbegvp3uoR0HFTRbthDv02CtvsyekwRe5VAuNl0RA@z>

---
 pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix b/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
index 42ad13e3a8fe..468f6e355a72 100644
--- a/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
@@ -1,13 +1,17 @@
 {
   qtModule,
   qtbase,
+  qtconnectivity,
   qtdeclarative,
+  qtwebsockets,
 }:
 
 qtModule {
   pname = "qtremoteobjects";
   propagatedBuildInputs = [
     qtbase
+    qtconnectivity
     qtdeclarative
+    qtwebsockets
   ];
 }
