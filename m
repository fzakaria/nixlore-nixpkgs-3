From: "Daneo Van Overloop" <7900887+daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/p2pool: expose setting `subAddress`
Date: Sun, 27 Dec 2026 14:25:00 +0000
Message-ID: <608071.patch.2b14133aa6b6@nixpkgs.nixlore.dev>
In-Reply-To: <608071@nixpkgs.nixlore.dev>
References: <608071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608071/commits/2b14133aa6b6330ff52c35e000707ad6599798cf
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `subaddress` can be used as a way to classify payments, and to
avoid exposing your wallet address. The upstream [documentation][0]
even says it is something one should be using by default when
receiving Monero.

P2pool supports this since [version 4.11][1].

[0]: https://docs.getmonero.org/public-address/subaddress/
[1]: https://github.com/SChernykh/p2pool/releases/tag/v4.11
---
 nixos/modules/services/networking/p2pool.nix | 42 ++++++++++++++++----
 1 file changed, 34 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
index 8d61e956c45e..4ededeb50cee 100644
--- a/nixos/modules/services/networking/p2pool.nix
+++ b/nixos/modules/services/networking/p2pool.nix
@@ -99,6 +99,17 @@ in
         '';
       };
 
+      subAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "";
+        description = ''
+          The Monero wallet's subaddress used for mining payouts. This address starts with an `8`.
+          It's recommended to store both your wallet and subaddress in an environment file to avoid it being saved in the nix store.
+          Requires {option}`services.p2pool.walletAddress` to be set.
+          See {option}`services.p2pool.environmentFile` for more details.
+        '';
+      };
+
       extraArgs = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         default = [ ];
@@ -126,11 +137,13 @@ in
           ```
           # In environment file:
           WALLET_ADDRESS=888tNkZrPN6JsEgekjMnABU4TBzc2Dt29EPAvkRxbANsAnjyPbb3iQ1YBRk1UXcdRsiKc9dhwMVgN5S9cQUiyoogDavup3H
+          SUBADDRESS=8xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
           ```
 
           ```
           # Service config
           services.p2pool.walletAddress = "$WALLET_ADDRESS";
+          services.p2pool.subAddress = "$SUBADDRESS";
           ```
         '';
       };
@@ -138,14 +151,24 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    assertions = lib.singleton {
-      assertion = cfg.walletAddress != "";
-      message = ''
-        A wallet address must be specified.
-        It's recommended to set `services.p2pool.walletAddress` to an environment variable of your choosing and provide
-        a filepath to `services.p2pool.environmentFile` with the corresponding variable and value.
-      '';
-    };
+    assertions = [
+      {
+        assertion = cfg.subAddress == "" || cfg.walletAddress != "";
+        message = ''
+          In order to use a subaddress, a wallet address must be specified.
+          It's recommended to set `services.p2pool.subAddress` to an environment variable of your choosing and provide
+          a filepath to `services.p2pool.environmentFile` with the corresponding variable and value.
+        '';
+      }
+      {
+        assertion = cfg.walletAddress != "";
+        message = ''
+          A wallet address must be specified.
+          It's recommended to set `services.p2pool.walletAddress` to an environment variable of your choosing and provide
+          a filepath to `services.p2pool.environmentFile` with the corresponding variable and value.
+        '';
+      }
+    ];
 
     users.users.p2pool = {
       isSystemUser = true;
@@ -192,6 +215,9 @@ in
       + "${lib.optionalString (cfg.sidechain == "nano") " \\\n --nano"}"
       + "${lib.optionalString cfg.socks5.enable " \\\n--socks5 ${cfg.socks5.ip}:${toString cfg.socks5.port}"}"
       + "${lib.optionalString (cfg.walletAddress != "") " \\\n--wallet ${cfg.walletAddress}"}"
+      + "${lib.optionalString (
+        cfg.walletAddress != "" && cfg.subAddress != ""
+      ) " \\\n--subaddress ${cfg.subAddress}"}"
       + lib.optionalString (cfg.extraArgs != [ ]) (lib.strings.concatStringsSep " \\\n" cfg.extraArgs);
 
       serviceConfig = {
