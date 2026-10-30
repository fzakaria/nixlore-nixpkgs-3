From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/gnome-initial-setup: allow configuration of gnome-initial-setup
Date: Fri, 30 Oct 2026 19:09:19 +0000
Message-ID: <581083.patch.50ab8a13e2ef@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/50ab8a13e2ef7e09ba5c1cf1add70487e9d20a29
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By generating a vendor.conf form the user's NixOS configuration, the user
can influence which pages are shown.  The software page is only relevant
for Fedora and therefore always skipped.  The timezone page is skipped,
when the user's configuration doesn't specify a timezone and therefore
allows systemd-timedated to manage the timezone. Lastly, the language page
is skipped, when imperativeLocale is false, because otherwise GNOME Initial
Setup would modify system level settings, which does not work.

During the keyboard page, in new user mode, GNOME Initial Setup attempts to
modify /etc/vconsole.conf  but this is prevented by the read-only file
system and only the per-user setting is applied.  The existing users mode
is currently disabled upstream.

Account management does not work, when mutableUsers is disabled and results
in an unrecoverable error.  Therefore, an evaluation assert it emitted,
when mutableUsers is set to false.  In previous NixOS releases, GNOME
Initial Setup is prevented from starting, so this assert does not apply
there.

The new dynamic configuration values are gated behind a system.stateVersion
version check, so older systems still get the values of the previously
existing vendor.conf.
---
 .../desktops/gnome/gnome-initial-setup.nix    | 86 ++++++++++++++++++-
 1 file changed, 85 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
index c105b2d2d491..fdc12ceb9253 100644
--- a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
@@ -8,6 +8,7 @@
 }:
 
 let
+  cfg = config.services.gnome.gnome-initial-setup;
 
   # GNOME initial setup's run is conditioned on whether
   # the gnome-initial-setup-done file exists in XDG_CONFIG_HOME
@@ -43,6 +44,10 @@ let
     '';
   };
 
+  settingsFormat = pkgs.formats.ini {
+    listToValue = l: lib.concatStringsSep ";" (map (s: lib.generators.mkValueStringDefault { } s) l);
+  };
+  configFile = settingsFormat.generate "vendor.conf" cfg.settings;
 in
 
 {
@@ -59,19 +64,98 @@ in
 
       enable = lib.mkEnableOption "GNOME Initial Setup, a Simple, easy, and safe way to prepare a new system";
 
+      settings = lib.mkOption {
+        type = settingsFormat.type;
+        default = { };
+        example = {
+          pages.skip = [
+            "language"
+            "keyboard"
+            "network"
+            "privacy"
+            "timezone"
+            "parental_controls"
+            "parent_password"
+          ];
+        };
+        description = ''
+          Vendor configuration to customise the initial setup dialogue.
+          See [here](https://gitlab.gnome.org/GNOME/gnome-initial-setup#vendor-configuration) for supported options.
+        '';
+      };
+
     };
 
   };
 
   ###### implementation
 
-  config = lib.mkIf config.services.gnome.gnome-initial-setup.enable {
+  config = lib.mkIf cfg.enable {
+
+    warnings =
+      lib.optional (builtins.elem "summary" cfg.settings.pages.skip) ''
+        Adding the "summary" page to `services.gnome.gnome-initial-setup.settings.pages.skip`
+        prevents the user from exiting the setup wizard and logging in. This
+        requires a forceful shutdown of the machine.
+      ''
+      ++
+        lib.optional
+          (
+            (lib.versionAtLeast config.system.stateVersion "27.05")
+            && (
+              builtins.elem "account" cfg.settings.pages.skip || builtins.elem "password" cfg.settings.pages.skip
+            )
+          )
+          ''
+            Adding the "account" or "password" page to
+            `services.gnome.gnome-initial-setup.settings.pages.skip` prevents GNOME
+            Initial Setup from properly creating a user account. Therefore, GNOME
+            Initial Setup does not exit cleanly, requiring a forceful shutdown of
+            the machine.
+          '';
+
+    assertions = [
+      {
+        # On systems before 27.05, GNOME Initial Setup is unable to start due to the existence of
+        # /run/gdm/gdm.ran-initial-setup. This module only provides configuration to preserve the
+        # previous behaviour of vendor.conf in case the user explicitly removes this file.
+        assertion = config.users.mutableUsers || (lib.versionOlder config.system.stateVersion "27.05");
+        message = ''
+          To function correctly, `services.gnome.gnome-initial-setup.enable`
+          requires `users.mutableUsers = true`. GNOME Initial Setup does not
+          exit cleanly when no user account is created, requiring a forceful
+          shutdown of the machine. Consider setting
+          `services.gnome.gnome-initial-setup.enable = false`.
+        '';
+      }
+    ];
+
+    services.gnome.gnome-initial-setup.settings = {
+      pages = {
+        skip =
+          if lib.versionOlder config.system.stateVersion "27.05" then
+            [
+              "account"
+              "software"
+              "password"
+              "timezone"
+            ]
+          else
+            [
+              "software"
+            ]
+            ++ lib.optional (!config.i18n.imperativeLocale) "language"
+            ++ lib.optional (config.time.timeZone != null) "timezone";
+      };
+    };
 
     environment.systemPackages = [
       pkgs.gnome-initial-setup
     ]
     ++ lib.optional (lib.versionOlder config.system.stateVersion "20.03") createGisStampFilesAutostart;
 
+    environment.etc."gnome-initial-setup/vendor.conf".source = configFile;
+
     services.displayManager.gdm.extraPackages = [
       pkgs.gnome-initial-setup
     ];
