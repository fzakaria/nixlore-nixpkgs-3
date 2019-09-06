From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Fri, 06 Sep 2019 15:21:27 +0000
Message-ID: <68147.c528897950@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-528897950
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i tried using this and it appears there is some config that should be shared between the iwd module.
This probably worked for because maybe you were using it before.

```diff
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 0dc4aec95ab..1d4c1dd585e 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -526,5 +526,11 @@ in {
       optional cfg.enableStrongSwan pkgs.strongswanNM ++ cfg.packages;
 
     services.udev.packages = cfg.packages;
+
+    systemd.services.iwd.wantedBy = mkIf (cfg.wifi.backend == "iwd") [ "multi-user.target" ];
+
+    systemd.tmpfiles.rules = mkIf (cfg.wifi.backend == "iwd") [
+      "d /var/lib/iwd 0700 root root -"
+    ];
   };
 }

```

with that it worked on my system.

I have to ask if they're really mutually exclusive? ~How does NetworkManager use iwd?~
Edit: looked and for nixos we need the same configuration as what's in the iwd module. Not sure there's a clearer way to not duplicate it, but I think it's fine for this change.
