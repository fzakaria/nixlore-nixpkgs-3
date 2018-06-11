From: "Ali Abrar" <aliabrar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Don't append signingConfigs to build.gradle
Date: Mon, 11 Jun 2018 17:28:41 +0000
Message-ID: <41855.patch.abddf4ab83f3@nixpkgs.nixlore.dev>
In-Reply-To: <41855@nixpkgs.nixlore.dev>
References: <41855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855/commits/abddf4ab83f3ec1f8bf1b2b4e16aa27c6d36a55d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/build-gradle-app.nix          | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/build-gradle-app.nix b/pkgs/development/mobile/androidenv/build-gradle-app.nix
index ee6783214723..f20f917c7738 100644
--- a/pkgs/development/mobile/androidenv/build-gradle-app.nix
+++ b/pkgs/development/mobile/androidenv/build-gradle-app.nix
@@ -85,18 +85,7 @@ stdenv.mkDerivation ({
         echo "RELEASE_KEY_ALIAS=${keyAlias}"
         echo "RELEASE_STORE_PASSWORD=${keyStorePassword}"
         echo "RELEASE_KEY_PASSWORD=${keyAliasPassword}"
-      ) >> local.properties
-
-      cat >>build.gradle <<EOF
-      signingConfigs {
-        release {
-          storeFile file(RELEASE_STORE_FILE)
-          storePassword RELEASE_STORE_PASSWORD
-          keyAlias RELEASE_KEY_ALIAS
-          keyPassword RELEASE_KEY_PASSWORD
-        }
-      }
-      EOF
+      ) >> gradle.properties
     ''}
     buildDir=`pwd`
     cp -r $ANDROID_HOME $buildDir/local_sdk
