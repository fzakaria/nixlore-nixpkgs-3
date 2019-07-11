From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 and Pantheon in the same system does not build
Date: Thu, 11 Jul 2019 01:59:48 +0000
Message-ID: <64611.c510296522@nixpkgs.nixlore.dev>
In-Reply-To: <64611@nixpkgs.nixlore.dev>
References: <64611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64611#issuecomment-510296522
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there's a bit of work to be done so that both these session can exist on a system
without conflicting with each other and making a session unusable.

At first something like
```diff
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index ef6820d3326..9e8482432b4 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -206,7 +206,7 @@ in {
       isSystem = true;
     };
 
-    environment.variables.GNOME_SESSION_DEBUG = optionalString cfg.debug "1";
+    environment.variables.GNOME_SESSION_DEBUG = mkIf cfg.debug "1";
 
     # Override default mimeapps
     environment.variables.XDG_DATA_DIRS = [ "${mimeAppsList}/share" ];
@@ -228,7 +228,7 @@ in {
     ];
 
     # Use the correct gnome3 packageSet
-    networking.networkmanager.basePackages =
+    networking.networkmanager.basePackages = mkDefault
       { inherit (pkgs) networkmanager modemmanager wpa_supplicant;
         inherit (pkgs.gnome3) networkmanager-openvpn networkmanager-vpnc
                               networkmanager-openconnect networkmanager-fortisslvpn

```

would need to be done so they'd at least build.

From there we'd probably have to eliminate having to set `NIX_GSETTINGS_OVERRIDES_DIR` and use #54150. Then make them not conflict.
