From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] androidenv: add support for google addons repository
Date: Sun, 25 Mar 2018 22:42:57 +0000
Message-ID: <37805.patch.1f14a683bf6a@nixpkgs.nixlore.dev>
In-Reply-To: <37805@nixpkgs.nixlore.dev>
References: <37805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37805/commits/1f14a683bf6ae8d5eec47f1c5dd04bd1b1802391
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/androidsdk.nix | 6 +++++-
 pkgs/development/mobile/androidenv/default.nix    | 6 ++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/androidsdk.nix b/pkgs/development/mobile/androidenv/androidsdk.nix
index 335b69d8c2ec..344805b9eab1 100644
--- a/pkgs/development/mobile/androidenv/androidsdk.nix
+++ b/pkgs/development/mobile/androidenv/androidsdk.nix
@@ -6,7 +6,7 @@
 , includeSources
 }:
 { platformVersions, abiVersions, useGoogleAPIs, useExtraSupportLibs ? false
-, useGooglePlayServices ? false, useInstantApps ? false }:
+, useGooglePlayServices ? false, useInstantApps ? false, useGoogleRepo ? false }:
 
 let inherit (stdenv.lib) makeLibraryPath; in
 
@@ -165,6 +165,10 @@ stdenv.mkDerivation rec {
        "ln -s ${addons.google_play_services}/google-play-services google_play_services"
      else ""}
 
+    ${if useGoogleRepo then
+       "ln -s ${addons.google_m2repository}/m2repository"
+     else ""}
+
     ${stdenv.lib.optionalString useInstantApps
        "ln -s ${addons.instant_apps}/whsdk instantapps"}
 
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 28b1bac77a82..549e6ec9b65c 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -135,6 +135,7 @@ rec {
     platformVersions = [ "21" ];
     abiVersions = [ "armeabi-v7a" "x86" ];
     useGoogleAPIs = true;
+    useGoogleRepo = true;
     useExtraSupportLibs = true;
     useGooglePlayServices = true;
   };
@@ -149,6 +150,7 @@ rec {
     platformVersions = [ "22" ];
     abiVersions = [ "armeabi-v7a" "x86" "x86_64"];
     useGoogleAPIs = true;
+    useGoogleRepo = true;
     useExtraSupportLibs = true;
     useGooglePlayServices = true;
   };
@@ -163,6 +165,7 @@ rec {
     platformVersions = [ "23" ];
     abiVersions = [ "armeabi-v7a" "x86" "x86_64"];
     useGoogleAPIs = true;
+    useGoogleRepo = true;
     useExtraSupportLibs = true;
     useGooglePlayServices = true;
     useInstantApps = true;
@@ -178,6 +181,7 @@ rec {
     platformVersions = [ "24" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
+    useGoogleRepo = true;
     useExtraSupportLibs = true;
     useGooglePlayServices = true;
     useInstantApps = true;
@@ -193,6 +197,7 @@ rec {
     platformVersions = [ "25" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
+    useGoogleRepo = true;
     useExtraSupportLibs = true;
     useGooglePlayServices = true;
     useInstantApps = true;
@@ -208,6 +213,7 @@ rec {
     platformVersions = [ "26" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
+    useGoogleRepo = true;
     useExtraSupportLibs = true;
     useGooglePlayServices = true;
     useInstantApps = true;
