From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] WIP: allow bgSupport for windowManagers as well
Date: Sat, 27 May 2017 14:35:47 +0000
Message-ID: <26156.patch.111ca6c913ba@nixpkgs.nixlore.dev>
In-Reply-To: <26156@nixpkgs.nixlore.dev>
References: <26156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26156/commits/111ca6c913baafa4e7480ed7ea099452acb60665
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/default.nix | 10 ++++++++++
 nixos/modules/services/x11/window-managers/i3.nix      |  1 +
 2 files changed, 11 insertions(+)

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 32ef34bdad2b..151d39fc5605 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -45,6 +45,7 @@ in
         example = [{
           name = "wmii";
           start = "...";
+          bgSupport = true;
         }];
         description = ''
           Internal option used to add some common line to window manager
@@ -53,6 +54,15 @@ in
         '';
         apply = map (d: d // {
           manage = "window";
+          start = d.start
+            + optionalString (d ? bgSupport && d.bgSupport)
+              ''
+                if [ -e $HOME/.background-image ]; then
+                  ${pkgs.feh}/bin/feh --bg-scale $HOME/.background-image
+                else
+                  ${pkgs.xorg.xsetroot}/bin/xsetroot -solid black
+                fi
+              '';
         });
       };
 
diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index c9b0669e7ba5..bbe9a813c73c 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -56,6 +56,7 @@ in
   config = mkIf cfg.enable {
     services.xserver.windowManager.session = [{
       name  = "i3";
+      bgSupport = true;
       start = ''
         ${cfg.extraSessionCommands}
 
