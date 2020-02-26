From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlp: 1.2.2 -> 1.3.1
Date: Wed, 26 Feb 2020 07:15:01 +0000
Message-ID: <81087.c591275704@nixpkgs.nixlore.dev>
In-Reply-To: <81087@nixpkgs.nixlore.dev>
References: <81087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81087#issuecomment-591275704
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 8e47d63edc8..bd8c072cf39 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -65,6 +65,9 @@ in
       # FIXME: Should this only happen when enableRDW = true?
       sockets.systemd-rfkill.enable = false;
       services.systemd-rfkill.enable = false;
+
+      # Have to set manually when using systemd.packages
+      services.tlp.wantedBy = [ "multi-user.target" ];
     };
   };
 }
```
