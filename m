From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gnome3: add environment.gnome3.enableExtensions option
Date: Sun, 09 Sep 2018 16:23:20 +0000
Message-ID: <46433.patch.06c75f4800c1@nixpkgs.nixlore.dev>
In-Reply-To: <46433@nixpkgs.nixlore.dev>
References: <46433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46433/commits/06c75f4800c1d2782a9b294aa2c52aae94e589aa
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option takes a list of packages / GNOME extensions that will be
(declaratively) enabled. The default value is null, meaning the
extensions are managed imperatively (backwards compatible).
---
 .../services/x11/desktop-managers/gnome3.nix  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index bbc7feb2d049..47882b2417be 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -141,6 +141,16 @@ in
       description = "Which packages gnome should exclude from the default environment";
     };
 
+    environment.gnome3.enableExtensions = mkOption {
+      default = null;
+      example = literalExample "with pkgs.gnomeExtensions; [ dash-to-dock ]";
+      type = with types; nullOr (listOf package);
+      description = ''
+        Which GNOME Shell Extensions to enable. If null, extensions are managed
+        imperatively via your browser and/or GNOME Tweaks.
+      '';
+    };
+
   };
 
   config = mkMerge [
@@ -309,6 +319,16 @@ in
         environment = mkForce {};
       };
 
+    services.xserver.desktopManager.gnome3.extraGSettingsOverrides =
+      let
+        extensions = config.environment.gnome3.enableExtensions;
+        extensionUuids = builtins.toJSON (map (x: x.uuid) extensions);
+      in
+        lib.optionalString (extensions != null) ''
+          [org.gnome.shell]
+          enabled-extensions=${extensionUuids}
+        '';
+
       # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-3-36/elements/core/meta-gnome-core-shell.bst
       environment.systemPackages = with pkgs.gnome3; [
         adwaita-icon-theme
