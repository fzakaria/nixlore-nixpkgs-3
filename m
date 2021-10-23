From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: allow setting a readable name for peers
Date: Sat, 23 Oct 2021 09:48:15 +0000
Message-ID: <71737.c950125785@nixpkgs.nixlore.dev>
In-Reply-To: <71737@nixpkgs.nixlore.dev>
References: <71737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71737#issuecomment-950125785
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an updated version of the rejected patch for nixpkgs master / 21.11
```diff
From 0d31b9131b0b29941b93e5c303d18199e988132b Mon Sep 17 00:00:00 2001
From: Pierre Bourdon <delroth@gmail.com>
Date: Wed, 23 Oct 2019 02:56:25 +0200
Subject: [PATCH] nixos/wireguard: allow setting a readable name for peers

---
 nixos/modules/services/networking/wireguard.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 55b84935b6c..1b11fe8e452 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -148,6 +148,12 @@ let
 
     options = {
 
+      name = mkOption {
+        default = null;
+        type = with types; nullOr str;
+        description = "An optional name for the peer.";
+      };
+
       publicKey = mkOption {
         example = "xTIBA5rboUvnH4htodjb6e697QjLERt1NAB4mZqp8Dg=";
         type = types.str;
@@ -271,18 +277,19 @@ let
         '';
       };
 
-  peerUnitServiceName = interfaceName: publicKey: dynamicRefreshEnabled:
+  peerUnitServiceName = interfaceName: name: dynamicRefreshEnabled:
     let
       keyToUnitName = replaceChars
         [ "/" "-"    " "     "+"     "="      ]
         [ "-" "\\x2d" "\\x20" "\\x2b" "\\x3d" ];
-      unitName = keyToUnitName publicKey;
+      unitName = keyToUnitName name;
       refreshSuffix = optionalString dynamicRefreshEnabled "-refresh";
     in
       "wireguard-${interfaceName}-peer-${unitName}${refreshSuffix}";
 
   generatePeerUnit = { interfaceName, interfaceCfg, peer }:
     let
+      name = if peer.name != null then peer.name else peer.publicKey;
       psk =
         if peer.presharedKey != null
           then pkgs.writeText "wg-psk" peer.presharedKey
@@ -295,10 +302,10 @@ let
       # We generate a different name (a `-refresh` suffix) when `dynamicEndpointRefreshSeconds`
       # to avoid that the same service switches `Type` (`oneshot` vs `simple`),
       # with the intent to make scripting more obvious.
-      serviceName = peerUnitServiceName interfaceName peer.publicKey dynamicRefreshEnabled;
+      serviceName = peerUnitServiceName interfaceName name dynamicRefreshEnabled;
     in nameValuePair serviceName
       {
-        description = "WireGuard Peer - ${interfaceName} - ${peer.publicKey}";
+        description = "WireGuard Peer - ${interfaceName} - ${name}";
         requires = [ "wireguard-${interfaceName}.service" ];
         after = [ "wireguard-${interfaceName}.service" ];
         wantedBy = [ "multi-user.target" "wireguard-${interfaceName}.service" ];
-- 
2.33.0

```
