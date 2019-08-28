From: =?utf-8?q?Tomasz_Czy=C5=BC?= <tomasz.czyz@eskapizm.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android licenses
Date: Wed, 28 Aug 2019 23:55:41 +0000
Message-ID: <67661.patch.3481182b31f5@nixpkgs.nixlore.dev>
In-Reply-To: <67661@nixpkgs.nixlore.dev>
References: <67661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67661/commits/3481182b31f55ad18e632afdeaec9c715d6e0132
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/android.section.md     | 17 +++++++++++++++++
 .../androidenv/compose-android-packages.nix     |  7 +++++++
 2 files changed, 24 insertions(+)

diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
index 237f3441874f..74ac9c3136bc 100644
--- a/doc/languages-frameworks/android.section.md
+++ b/doc/languages-frameworks/android.section.md
@@ -85,6 +85,23 @@ For each requested system image we can specify the following options:
 * `abiVersions` specifies what kind of ABI version of each system image should
   be included. Defaults to: `armeabi-v7a`.
 
+* `licenses` specifies accepted licenses in a form of `<filename> = <license-hash>`.
+  
+  As of 2019, popular set is:
+  ```
+  {
+      android-googletv-license = "601085b94cd77f0b54ff86406957099ebe79c4d6";
+      android-sdk-license = "24333f8a63b6825ea9c5514f83c2829b004d1fee";
+      android-sdk-preview-license = "84831b9409646a918e30573bab4c9c91346d8abd";
+      google-gdk-license = "33b6a2b64607f11b759f320ef9dff4ae5c47d97a";
+      mips-android-sysimage-license = "e9acab5b5fbb560a72cfaecce8946896ff6aab9d";
+  }
+  ```
+
+  To accept other licenses, you may need to install SDK yourself, run
+  `sdkmanager --update`, accept licenses (if you wish) and then recover hashes
+  from `ANDROID_HOME/libexec/android-sdk/licenses` folder.
+
 Most of the function arguments have reasonable default settings.
 
 When building the above expression with:
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 935a4a4f2fbb..a344e4581bf2 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -18,6 +18,7 @@
 , useGoogleAPIs ? false
 , useGoogleTVAddOns ? false
 , includeExtras ? []
+, licenses ? {}  # {<file-name>: <license-hash>}
 }:
 
 let
@@ -193,6 +194,8 @@ rec {
     You must accept the Android Software Development Kit License Agreement at
     https://developer.android.com/studio/terms
     by setting nixpkgs config option 'android_sdk.accept_license = true;'
+
+    Except that, you may need to provide accepted licenses to your android SDK composition.
   '' else import ./tools.nix {
     inherit deployAndroidPackage requireFile packages toolsVersion autoPatchelfHook makeWrapper os pkgs pkgs_i686;
     inherit (stdenv) lib;
@@ -254,6 +257,10 @@ rec {
       do
           ln -s $i $out/bin
       done
+
+      # create license files in top sdk path
+      mkdir $out/licenses
+      ${builtins.concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs (k: v: "echo -e '\n${v}' > $out/licenses/${k}") licenses))}
     '';
   };
 }
