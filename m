From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wrapFirefox: add user configuration options to the wrapper
Date: Sun, 24 Mar 2019 08:08:19 +0000
Message-ID: <58195.patch.6cd77f9c04ec@nixpkgs.nixlore.dev>
In-Reply-To: <58195@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195/commits/6cd77f9c04ec6720f219efc6468bbed2152c0fbe
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses MOZ_POLICIES_DIR and MOZ_AUTOCONFIG_DIR to point firefox
to the users configuration.
---
 .../networking/browsers/firefox/wrapper.nix   | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 90df5c40395a..7fbf0a8d8f43 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, makeDesktopItem, makeWrapper, lndir, config
+{ stdenv, lib, makeDesktopItem, makeWrapper, lndir, runCommand, writeText, config
 
 ## various stuff that can be plugged in
 , flashplayer, hal-flash
@@ -25,6 +25,8 @@ let
     , nameSuffix ? ""
     , icon ? browserName
     , extraPlugins ? []
+    , extraPrefs ? ""
+    , extraPolicies ? {}
     , extraNativeMessagingHosts ? []
     , gdkWayland ? false
     }:
@@ -81,6 +83,25 @@ let
             ++ lib.optional (config.pulseaudio or true) libpulseaudio;
       gtk_modules = [ libcanberra-gtk2 ];
 
+      enterprisePolicies = {
+        policies = extraPolicies;
+      };
+
+      policiesJson = writeText "policies.json"
+        (builtins.toJSON enterprisePolicies);
+
+      mozillaCfg = writeText "mozilla.cfg" ''
+        // First line must be a comment
+        // User customization
+        ${extraPrefs}
+      '';
+
+      firefox-user-config = runCommand "firefox-user-config" {} ''
+        mkdir $out
+        cp ${policiesJson} "$out/policies.json"
+        cp ${mozillaCfg} "$out/mozilla.cfg"
+      '';
+
     in stdenv.mkDerivation {
       inherit name;
 
@@ -127,6 +148,8 @@ let
             --suffix PATH ':' "$out${browser.execdir or "/bin"}" \
             --set MOZ_APP_LAUNCHER "${browserName}${nameSuffix}" \
             --set MOZ_SYSTEM_DIR "$out/lib/mozilla" \
+            --set MOZ_POLICIES_DIR "${firefox-user-config}" \
+            --set MOZ_AUTOCONFIG_DIR "${firefox-user-config}" \
             ${lib.optionalString gdkWayland ''
               --set GDK_BACKEND "wayland" \
             ''}${lib.optionalString (browser ? gtk3)
