From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Sun, 09 Dec 2018 17:41:38 +0000
Message-ID: <40878.c445556689@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-445556689
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this patch in my tree which works for ZSH:
```
modified   nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -180,6 +180,12 @@ in {
                               networkmanager-openconnect networkmanager-fortisslvpn
                               networkmanager-iodine networkmanager-l2tp; };
 
+    environment.interactiveShellInit = ''
+      if [[ "$VTE_VERSION" > 3405 ]]; then
+        source "${pkgs.gnome3.vte}/etc/profile.d/vte.sh"
+      fi
+    '';
+
     # Needed for themes and backgrounds
     environment.pathsToLink = [ "/share" ];
 
```

Edit: I see I posted this exact diff above :laughing: 

Kinda forgot about this, should really subit a PR.
