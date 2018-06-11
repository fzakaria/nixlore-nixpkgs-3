From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Fix gradle build
Date: Mon, 11 Jun 2018 17:28:42 +0000
Message-ID: <41855.patch.fe04fe868b0c@nixpkgs.nixlore.dev>
In-Reply-To: <41855@nixpkgs.nixlore.dev>
References: <41855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855/commits/fe04fe868b0cbf8fd349101e883eaaa7a4196300
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/build-gradle-app.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/build-gradle-app.nix b/pkgs/development/mobile/androidenv/build-gradle-app.nix
index f20f917c7738..7601fe14d0a2 100644
--- a/pkgs/development/mobile/androidenv/build-gradle-app.nix
+++ b/pkgs/development/mobile/androidenv/build-gradle-app.nix
@@ -100,8 +100,9 @@ stdenv.mkDerivation ({
     export APP_HOME=`pwd`
 
     mkdir -p .m2/repository
-    for dep in $DEPENDENCIES ; do
-      cp -RL $dep/m2/* .m2/repository/ ; done
+    if [ -d "$DEPENDENCIES/m2" ] ; then
+      cp -RL "$DEPENDENCIES"/m2/* .m2/repository/
+    fi
     chmod -R 755 .m2
     mkdir -p .m2/repository/com/android/support
     cp -RL local_sdk/extras/android/m2repository/com/android/support/* .m2/repository/com/android/support/
