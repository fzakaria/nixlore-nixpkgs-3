From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.xfce: use 'XFCE' as the session name
Date: Sat, 28 Mar 2020 14:21:08 +0000
Message-ID: <83589.c605453703@nixpkgs.nixlore.dev>
In-Reply-To: <83589@nixpkgs.nixlore.dev>
References: <83589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83589#issuecomment-605453703
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option 2 would be something like:

``` patch
nixos.display-managers: use new attribute for desktop names

1 file changed, 4 insertions(+), 1 deletion(-)
nixos/modules/services/x11/display-managers/default.nix | 5 ++++-

modified   nixos/modules/services/x11/display-managers/default.nix
@@ -412,6 +412,9 @@ in
             (dm: wm: let
               sessionName = "${dm.name}${optionalString (wm.name != "none") ("+" + wm.name)}";
               script = xsession dm wm;
+              desktopNames = if dm ? desktopNames
+                             then concatStringsSep ";" dm.desktopNames
+                             else sessionName;
             in
               optional (dm.name != "none" || wm.name != "none")
                 (pkgs.writeTextFile {
@@ -427,7 +430,7 @@ in
                     TryExec=${script}
                     Exec=${script}
                     Name=${sessionName}
-                    DesktopNames=${sessionName}
+                    DesktopNames=${desktopNames}
                   '';
                 } // {
                   providedSessions = [ sessionName ];
```

``` patch
nixos.xfce: set desktopNames

1 file changed, 1 insertion(+)
nixos/modules/services/x11/desktop-managers/xfce.nix | 1 +

modified   nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -129,6 +129,7 @@ in
 
     services.xserver.desktopManager.session = [{
       name = "xfce";
+      desktopNames = [ "XFCE" ];
       bgSupport = true;
       start = ''
         ${pkgs.runtimeShell} ${pkgs.xfce.xfce4-session.xinitrc} &
```
