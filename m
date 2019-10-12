From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouthd consumes 60% CPU on one core
Date: Sat, 12 Oct 2019 17:10:59 +0000
Message-ID: <71034.c541343779@nixpkgs.nixlore.dev>
In-Reply-To: <71034@nixpkgs.nixlore.dev>
References: <71034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71034#issuecomment-541343779
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I quickly applied the following:

```
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index aeee48de701..7b33d4f5ad4 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -220,10 +220,8 @@ in
       exec ${lightdm}/sbin/lightdm
     '';
 
-    # Replaces getty and plymouth quit since it quits plymouth on it's own.
     systemd.services.display-manager.conflicts = [
       "getty@tty7.service"
-      "plymouth-quit.service"
      ];
 
     # Pull in dependencies of services we replace.
@@ -240,11 +238,6 @@ in
       "user.slice"
     ];
 
-    # lightdm stops plymouth so when it fails make sure plymouth stops.
-    systemd.services.display-manager.onFailure = [
-      "plymouth-quit.service"
-    ];
-
     systemd.services.display-manager.serviceConfig = {
       BusName = "org.freedesktop.DisplayManager";
       IgnoreSIGPIPE = "no";
```

and the stray `@lymouthd --mode=boot --pid-file=/run/plymouth/pid --attach-to-session` process indeed disappeared (and doesn't burn CPU anymore).

@worldofpeace, any ideas?
