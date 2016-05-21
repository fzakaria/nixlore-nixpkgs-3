From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing network-manager.service systemd unit
Date: Sat, 21 May 2016 02:35:24 +0000
Message-ID: <15552.c220754052@nixpkgs.nixlore.dev>
In-Reply-To: <15552@nixpkgs.nixlore.dev>
References: <15552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15552#issuecomment-220754052
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a wild guess: it's due to the multiple-outputs split of NetworkManager. Does this help?

```
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index e9eea6a..e17d77b 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -240,7 +240,7 @@ in {
       uid = config.ids.uids.avahi-autoipd;
     }];

-    systemd.packages = cfg.packages;
+    systemd.packages = cfg.packages.out;

     # Create an initialisation service that both starts
     # NetworkManager when network.target is reached,
```
