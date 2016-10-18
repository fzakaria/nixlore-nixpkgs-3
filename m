From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service not started
Date: Tue, 18 Oct 2016 22:15:53 +0000
Message-ID: <19409.c254655457@nixpkgs.nixlore.dev>
In-Reply-To: <19409@nixpkgs.nixlore.dev>
References: <19409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19409#issuecomment-254655457
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated in another issue on `wpa_supplicant` misbehavior https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-250216237 `wantedBy` is wrong in both modules. Also I think that @shlevy s fix is not needed.

> Both look broken to me since they have `wantedBy = [ "network.target" ]` when they really should have `wants = [ "network.target" ]` and _maybe_ `wantedBy = [ "multi-user.target" ];`.

[upstream service file](http://w1.fi/cgit/hostap/tree/wpa_supplicant/systemd/wpa_supplicant.service.in)

Here's an untested patch
```
From 02fa8d07ad0671ee41b0fdaf015d686b65d4c514 Mon Sep 17 00:00:00 2001
From: Alexander Ried <ried@mytum.de>
Date: Wed, 19 Oct 2016 00:09:49 +0200
Subject: [PATCH] supplicant: fix dependencies

---
 nixos/modules/services/networking/supplicant.nix     | 3 ++-
 nixos/modules/services/networking/wpa_supplicant.nix | 6 ++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index e433ec7..0c459fb 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -34,7 +34,8 @@ let
       '';
     in
       { description = "Supplicant ${iface}${optionalString (iface=="WLAN"||iface=="LAN") " %I"}";
-        wantedBy = [ "network.target" ] ++ deps;
+        wantedBy = [ "multi-user.target" ] ++ deps;
+        wants = [ "network.target" ];
         bindsTo = deps;
         after = deps;
         before = [ "network.target" ];
diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index a344d78..5657b91 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -128,9 +128,11 @@ in {
     in {
       description = "WPA Supplicant";

-      after = [ "network.target" ] ++ lib.concatMap deviceUnit ifaces;
+      after = lib.concatMap deviceUnit ifaces;
+      before = [ "network.target" ];
+      wants = [ "network.target" ];
       requires = lib.concatMap deviceUnit ifaces;
-      wantedBy = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];

       path = [ pkgs.wpa_supplicant ];

```
Can someone who uses one of the broken modules please test if this fixes the issue (even better if both modules are tested)? I'm a bit reluctant on filing a PR blindly

CC @shlevy @ttuegel @NeQuissimus
