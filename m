From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xsession: Add a new `xsession` type that does almost the same thing as `xterm`
Date: Mon, 09 Sep 2019 18:29:44 +0000
Message-ID: <68371.patch.4e65a658fcac@nixpkgs.nixlore.dev>
In-Reply-To: <68371@nixpkgs.nixlore.dev>
References: <68371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68371/commits/4e65a658fcac7aa03eac883ad23ef97beb76b580
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xterm` is badly named and is confusing users.
`xsession` is a far more descriptive name that will guide the user to
create a working session by themselves.
---
 .../services/x11/desktop-managers/default.nix |  2 +-
 .../x11/desktop-managers/xsession.nix         | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/x11/desktop-managers/xsession.nix

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index dfb84113e130..16e584044bb2 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -20,7 +20,7 @@ in
   imports = [
     ./none.nix ./xterm.nix ./xfce.nix ./xfce4-14.nix ./plasma5.nix ./lumina.nix
     ./lxqt.nix ./enlightenment.nix ./gnome3.nix ./kodi.nix ./maxx.nix
-    ./mate.nix ./pantheon.nix ./surf-display.nix
+    ./mate.nix ./pantheon.nix ./surf-display.nix ./xsession.nix
   ];
 
   options = {
diff --git a/nixos/modules/services/x11/desktop-managers/xsession.nix b/nixos/modules/services/x11/desktop-managers/xsession.nix
new file mode 100644
index 000000000000..05355e612860
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/xsession.nix
@@ -0,0 +1,33 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.xserver.desktopManager.xsession;
+
+in
+
+{
+  options = {
+
+    services.xserver.desktopManager.xsession.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Enable ~/.xsession as a desktop manager.";
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    services.xserver.desktopManager.session = singleton
+      { name = "xsession";
+        start = ''
+          ${pkgs.gnome3.zenity}/bin/zenity --error --text 'The user must provide a ~/.xsession file containing session startup commands.' --no-wrap
+        '';
+      };
+
+  };
+
+}
