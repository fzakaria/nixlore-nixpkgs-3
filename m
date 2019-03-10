From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Sun, 10 Mar 2019 13:16:26 +0000
Message-ID: <56904.c471298118@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-471298118
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why, but this fixes my problem (tested with `nixos-rebuild build-vm && ./result/bin/run-terry-vm`):

```
diff --git a/nixos/services/x.nix b/nixos/services/x.nix
index b335e14..8af015c 100644
--- a/nixos/services/x.nix
+++ b/nixos/services/x.nix
@@ -1,4 +1,4 @@
-{ pkgs, configDir, ...  }:
+{ pkgs, ...  }:
 
 {
   autorun    = true;
@@ -16,8 +16,5 @@
     };
   };
 
-  windowManager.i3 = {
-    enable = true;
-    configFile = "${configDir}/i3/config";
-  };
+  windowManager.i3.enable = true;
 }
```
