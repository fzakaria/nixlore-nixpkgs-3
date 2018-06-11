From: "Ali Abrar" <aliabrar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] add signing to buildGradleApp
Date: Mon, 11 Jun 2018 17:28:39 +0000
Message-ID: <41855.patch.1cc64da8d4ba@nixpkgs.nixlore.dev>
In-Reply-To: <41855@nixpkgs.nixlore.dev>
References: <41855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855/commits/1cc64da8d4bad1f1134103fa466f627c4544acd6
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/build-gradle-app.nix    | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/build-gradle-app.nix b/pkgs/development/mobile/androidenv/build-gradle-app.nix
index d1d7abdc9634..8921e78528ce 100644
--- a/pkgs/development/mobile/androidenv/build-gradle-app.nix
+++ b/pkgs/development/mobile/androidenv/build-gradle-app.nix
@@ -78,6 +78,25 @@ stdenv.mkDerivation ({
                           };
 
   buildPhase = ''
+    ${stdenv.lib.optionalString release ''
+      # Provide key signing attributes
+      ( echo "RELEASE_STORE_FILE=${keyStore}"
+        echo "RELEASE_KEY_ALIAS=${keyAlias}"
+        echo "RELEASE_STORE_PASSWORD=${keyStorePassword}"
+        echo "RELEASE_KEY_PASSWORD=${keyAliasPassword}"
+      ) >> local.properties
+
+      cat >>build.gradle <<EOF
+      signingConfigs {
+        release {
+          storeFile file(RELEASE_STORE_FILE)
+          storePassword RELEASE_STORE_PASSWORD
+          keyAlias RELEASE_KEY_ALIAS
+          keyPassword RELEASE_KEY_PASSWORD
+        }
+      }
+      EOF
+    ''}
     buildDir=`pwd`
     cp -r $ANDROID_HOME $buildDir/local_sdk
     chmod -R 755 local_sdk
