From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build nixos-unstable: ...user-environment/share/mime/packages' does not exist!
Date: Thu, 06 Sep 2018 17:51:42 +0000
Message-ID: <46162.c419184114@nixpkgs.nixlore.dev>
In-Reply-To: <46162@nixpkgs.nixlore.dev>
References: <46162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46162#issuecomment-419184114
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you see if applying the following patch helps?
```
diff --git i/nixos/modules/config/xdg/mime.nix w/nixos/modules/config/xdg/mime.nix
index a21da05370e..825fb1975a5 100644
--- i/nixos/modules/config/xdg/mime.nix
+++ w/nixos/modules/config/xdg/mime.nix
@@ -15,7 +15,10 @@ with lib;
   };
 
   config = mkIf config.xdg.mime.enable {
-    environment.pathsToLink = [ "/share/mime" ];
+    environment.pathsToLink = [ 
+      "/share/mime" 
+      "/share/mime/packages" 
+    ];
 
     environment.systemPackages = [ 
       # this package also installs some useful data, as well as its utilities 
```
I'll be surprised if this works, since if it does I would have expected things to be broken before (nothing linked that path previously).
