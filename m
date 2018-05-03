From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GDM wayland improvements
Date: Thu, 03 May 2018 10:36:43 +0000
Message-ID: <39615.c386254010@nixpkgs.nixlore.dev>
In-Reply-To: <39615@nixpkgs.nixlore.dev>
References: <39615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39615#issuecomment-386254010
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, tested a bunch of plymouth service configurations in vms.

Configurations which make the plymouth -> gdm transition smooth (ie. the plymouth splash freezes until gdm is ready to display) causes plymouth to not shut down properly when using other display managers.

The problem is probably that to get a smooth transition from plymouth to the display manager  the display manager needs to take care of shutting plymouth down at the correct time (eg. with service files: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-352192677). This works with gdm since it's built with plymouth support and will shutdown plymouth (see, [gdm.service](https://github.com/GNOME/gdm/blob/7ecebfe90af4d67057e3cbce4142915af768f409/data/gdm.service.in)).

The best short term solution is probably to just make sure that plymouth quits properly with all display managers and not bother trying to fix the longstanding issue with choppy transitions.

This produces a working setup for gdm wayland on my hardware. Tested all the display managers in a VM and plymouth gets shut down properly:
```diff
    nixos/plymouth: multi-user.target wants plymouth-quit-wait.service
    
    This is apparent from the service file directory in plymouth:
    ├── multi-user.target.wants
    │   ├── plymouth-quit.service -> ../plymouth-quit.service
    │   └── plymouth-quit-wait.service -> ../plymouth-quit-wait.service
    
    Leaving it unspecified caused gdm-wayland to crash on boot, see #39615.
    
    The change made other display managers not quit plymouth properly however. By
    removing "multi-user.target" from `plymouth-quit.after` this is resolved.

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index f8fb8a64cb9..e4223bae7d3 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -87,9 +87,10 @@ in
 
     systemd.services.plymouth-kexec.wantedBy = [ "kexec.target" ];
     systemd.services.plymouth-halt.wantedBy = [ "halt.target" ];
+    systemd.services.plymouth-quit-wait.wantedBy = [ "multi-user.target" ];
     systemd.services.plymouth-quit = {
       wantedBy = [ "multi-user.target" ];
-      after = [ "display-manager.service" "multi-user.target" ];
+      after = [ "display-manager.service" ];
     };
     systemd.services.plymouth-poweroff.wantedBy = [ "poweroff.target" ];
     systemd.services.plymouth-reboot.wantedBy = [ "reboot.target" ];
```

cc @abbradar does this look sane to you, you probably know the most about how plymouth should work in nixos
