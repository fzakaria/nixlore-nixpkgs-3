From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Sat, 16 Jun 2018 03:25:21 +0000
Message-ID: <40878.c397782973@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-397782973
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, weird, I'm specifically running this diff on unstable:
```
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 27b62df7097..2cc222d4d95 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -185,6 +185,12 @@ in {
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

I'm able to launch bash (from zsh) and the directory successfully updates when creating new terminals, though I can't quite remember if I tested things out with bash in a VM.

edit: managed to do ctrl-return
