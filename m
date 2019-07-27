From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] Use ! instead of == false
Date: Sat, 27 Jul 2019 20:22:16 +0000
Message-ID: <65480.patch.e466fc3f57f7@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/e466fc3f57f770326837dc1a8efe258e6a84f51b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index b62ef909cea5..2d7bd394038e 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -25,8 +25,8 @@ mkDerivation rec {
 
   nativeBuildInputs = [ cmake qttools ];
 
-  cmakeFlags = lib.optionals (enablePlasmoidSupport == false) ["-DNO_PLASMOID=ON"]
-    ++ lib.optionals (enableKioPluginSupport == false) ["-DNO_FILE_ITEM_ACTION_PLUGIN=ON"]
+  cmakeFlags = lib.optionals (!enablePlasmoidSupport) ["-DNO_PLASMOID=ON"]
+    ++ lib.optionals (!enableKioPluginSupport) ["-DNO_FILE_ITEM_ACTION_PLUGIN=ON"]
     ++ lib.optionals systemdSupport ["-DSYSTEMD_SUPPORT=ON"]
   ;
   # Without this hook, `make install` fails since it tries to write to ${qtbase.out}/lib/qt-<version>/...
