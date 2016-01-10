From: "Mateusz Czaplinski" <czapkofan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] network-manager: declarative config
Date: Sun, 10 Jan 2016 20:33:55 +0000
Message-ID: <12307.patch.fc2d5c014a24@nixpkgs.nixlore.dev>
In-Reply-To: <12307@nixpkgs.nixlore.dev>
References: <12307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12307/commits/fc2d5c014a2400f30a6089819bdfcce4ccc4a9cc
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/networkmanager.nix    | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 9912ad9ae3fc..fbc8b970092f 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -75,6 +75,25 @@ let
     ${coreutils}/bin/rm -f $tmp $tmp.ns
   '';
 
+  createWifi = ssid: opt: {
+    # TODO(akavel): find out how to make sure that user's custom/changed files won't be overridden by those below?
+    target = "NetworkManager/system-connections/__${ssid}";
+    mode = "0400";
+    text = ''
+      [connection]
+      type=wifi
+      id=${ssid}
+
+      [wifi]
+      ssid=${ssid}
+
+      [wifi-security]
+      ${optionalString (opt.psk != null) ''
+      key-mgmt=wpa-psk
+      psk=${opt.psk}''}
+    '';
+  };
+
   dispatcherTypesSubdirMap = {
     "basic" = "";
     "pre-up" = "pre-up.d/";
@@ -213,6 +232,7 @@ in {
            { source = overrideNameserversScript;
              target = "NetworkManager/dispatcher.d/02overridedns";
            }
+      ++ mapAttrsToList createWifi config.networking.wireless.networks
       ++ lib.imap (i: s: {
         text = s.source;
         target = "NetworkManager/dispatcher.d/${dispatcherTypesSubdirMap.${s.type}}03userscript${lib.fixedWidthNumber 4 i}";
