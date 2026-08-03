From: "Zack Weinberg" <zack@owlfolio.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] services/chrony: new option `keyFile`
Date: Mon, 03 Aug 2026 18:54:04 +0000
Message-ID: <548902.patch.e4152f4e66da@nixpkgs.nixlore.dev>
In-Reply-To: <548902@nixpkgs.nixlore.dev>
References: <548902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548902/commits/e4152f4e66da8d37596d15c366df75ac5b9a22bf
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people who actually need it, this makes chrony’s symmetric packet
authentication feature usable.  For everyone else, it eliminates an
annoying warning message from chronyd on every boot.

Fixes #445035.
---
 .../manual/release-notes/rl-2705.section.md   |  4 ++++
 .../services/networking/ntp/chrony.nix        | 24 ++++++++++++++++---
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..ad3c30d74c11 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -87,6 +87,10 @@
   - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
   - `nemo-seahorse` is now a Nemo action instead of a Nemo extension. Install it directly with `environment.systemPackages` instead of overriding `nemo-with-extensions`.
 
+- `services.chrony` now offers an option to control the location of the file containing symmetric packet authentication keys, [`services.chrony.keyFile`](#opt-services.chrony.keyFile).  By default, symmetric packet authentication is turned off (public NTP pools do not use this feature of the protocol) and regardless of how the option is set, the module will no longer create an empty keyfile.
+   If you manually added keys to the empty file that older versions of this module would create, you will need to set the option, or the keys will not be used.  You should also move the file to a more suitable location, and verify it has appropriate permissions; for security reasons, it’s not supposed to be inside the chrony state directory, and the chrony service user is not supposed to be able to modify it.
+   If the file [`${services.chrony.directory}`](#opt-services.chrony.directory)`/chrony.keys` (usually `/var/lib/chrony/chrony.keys`) exists and is empty, it is safe to delete it after the upgrade.
+
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index d8d49552aa51..57d5bf8b21f2 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -11,7 +11,6 @@ let
 
   stateDir = cfg.directory;
   driftFile = "${stateDir}/chrony.drift";
-  keyFile = "${stateDir}/chrony.keys";
   rtcFile = "${stateDir}/chrony.rtc";
 
   configFile = pkgs.writeText "chrony.conf" ''
@@ -31,7 +30,7 @@ let
     ${lib.optionalString cfg.makestep.enable "makestep ${toString cfg.makestep.threshold} ${toString cfg.makestep.limit}"}
 
     driftfile ${driftFile}
-    keyfile ${keyFile}
+    ${lib.optionalString (cfg.keyFile != null && cfg.keyFile != "") "keyfile ${cfg.keyFile}"}
     ${lib.optionalString (cfg.enableRTCTrimming) "rtcfile ${rtcFile}"}
     ${lib.optionalString (cfg.enableNTS) "ntsdumpdir ${stateDir}"}
 
@@ -152,6 +151,26 @@ in
         '';
       };
 
+      keyFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          Absolute pathname of a file containing NTP packet authentication keys.
+
+          Because these keys are shared secrets, chronyd requires this file to be owned by
+          root (*not* the chrony user), writable only by root, and readable only by root
+          and the chrony group.  Also, it should *not* be stored within chrony's state
+          directory ([](#opt-services.chrony.directory)), because the chrony user can
+          clobber any file in this directory, regardless of ownership.
+
+          ::: {.note}
+          Packet authentication keys have to be shared with all configured NTP servers.
+          If you're not running your own private NTP pool, you probably want the
+          [](#opt-services.chrony.enableNTS) option instead.
+          :::
+        '';
+      };
+
       initstepslew = {
         enabled = lib.mkOption {
           type = lib.types.bool;
@@ -272,7 +291,6 @@ in
     systemd.tmpfiles.rules = [
       "d ${stateDir} 0750 chrony chrony - -"
       "f ${driftFile} 0640 chrony chrony - -"
-      "f ${keyFile} 0640 root chrony - -"
     ]
     ++ lib.optionals cfg.enableRTCTrimming [
       "f ${rtcFile} 0640 chrony chrony - -"
