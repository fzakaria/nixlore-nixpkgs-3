From: "Bernardo Meurer" <meurerbernardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlp: force necessary settings
Date: Sat, 29 Feb 2020 03:14:37 +0000
Message-ID: <81346.patch.9def8e15f815@nixpkgs.nixlore.dev>
In-Reply-To: <81346@nixpkgs.nixlore.dev>
References: <81346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81346/commits/9def8e15f815fd3c1c4155acf201bc0e81dc31d5
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLP is very sensitive to certain system settings that we take care to
disable/nullify in the module code. This takes the further step to
mkForce those options to ensure no insane behavior if the user attempts
to set them in disagreement with the module.
---
 nixos/modules/services/hardware/tlp.nix | 27 +++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 3962d7b15989..070c7958c24d 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -37,6 +37,21 @@ in
 
   ###### implementation
   config = mkIf cfg.enable {
+    warnings = with builtins.isNull;
+    if !isNull config.powerManagement.scsiLinkPolicy then
+      [ "You've set a non-null value for powerManagement.scsiLinkPolicy. The TLP module will override that decision." ]
+    else if !isNull config.powerManagement.cpuFreqGovernor then
+      [ "You've set a non-null value for powerManagement.cpuFreqGovernor. The TLP module will override that decision." ]
+    else if !isNull config.powerManagement.cpufreq.max then
+      [ "You've set a non-null value for powerManagement.cpufreq.max. The TLP module will override that decision." ]
+    else if !isNull config.powerManagement.cpufreq.min then
+      [ "You've set a non-null value for powerManagement.cpufreq.min. The TLP module will override that decision." ]
+    else if config.systemd.services.systemd-rfkill.enable == true then
+      [ "You've enabled systemd.services.systemd-rfkill. The TLP module will forcefully disable it." ]
+    else if config.systemd.sockets.systemd-rfkill.enable == true then
+      [ "You've enabled systemd.sockets.systemd-rfkill. The TLP module will forcefully disable it." ]
+    else [];
+
     boot.kernelModules = [ "msr" ];
 
     environment.etc = {
@@ -51,10 +66,10 @@ in
     # FIXME: When the config is parametrized we need to move these into a
     # conditional on the relevant options being enabled.
     powerManagement = {
-      scsiLinkPolicy = null;
-      cpuFreqGovernor = null;
-      cpufreq.max = null;
-      cpufreq.min = null;
+      scsiLinkPolicy = lib.mkForce null;
+      cpuFreqGovernor = lib.mkForce null;
+      cpufreq.max = lib.mkForce null;
+      cpufreq.min = lib.mkForce null;
     };
 
     services.udev.packages = [ tlp ];
@@ -64,8 +79,8 @@ in
       # XXX: These must always be disabled/masked according to [1].
       #
       # [1]: https://github.com/linrunner/TLP/blob/a9ada09e0821f275ce5f93dc80a4d81a7ff62ae4/tlp-stat.in#L319
-      sockets.systemd-rfkill.enable = false;
-      services.systemd-rfkill.enable = false;
+      sockets.systemd-rfkill.enable = lib.mkForce false;
+      services.systemd-rfkill.enable = lib.mkForce false;
 
       services.tlp = {
         # XXX: The service should reload whenever the configuration changes,
