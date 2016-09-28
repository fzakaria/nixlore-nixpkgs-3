From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Wed, 28 Sep 2016 20:25:29 +0000
Message-ID: <19054.patch.00d1106f5e3e@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054/commits/00d1106f5e3e915acc3957d56089f4a805912506
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

29caa185a7e4aaa0d621a4f117f3e8f653261fda introduced a bug where when
using i3 and no desktopmanager, it would start xterm and not i3.

Example configuration:

    services.xserver.displayManager.lightdm.enable = true;
    services.xserver.windowManager.i3.enable = true;

when starting up you would get i3 sort of, but xterm would be started
as your user-session.

This was fixable by setting:

    services.xserver.desktopManager.default = "none";

as well, but this was definitely a surprise which broke my system. I
don't think this regression was intentional, so here we are fixing it.
---
 nixos/modules/services/x11/display-managers/lightdm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 33cd51f37c68..e2332ba034d3 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -63,7 +63,7 @@ let
     let
       dm = xcfg.desktopManager.default;
       wm = xcfg.windowManager.default;
-    in dm + optionalString (wm != "none") (" + " + wm);
+    in dm + optionalString (wm != "" && wm != "none") (" + " + wm);
 in
 {
   # Note: the order in which lightdm greeter modules are imported
