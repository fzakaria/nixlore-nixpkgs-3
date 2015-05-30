From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grsecurity: configure via sysctl
Date: Sat, 30 May 2015 23:30:30 +0000
Message-ID: <8080.patch.9ba80ae815fe@nixpkgs.nixlore.dev>
In-Reply-To: <8080@nixpkgs.nixlore.dev>
References: <8080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8080/commits/9ba80ae815fe53e0c1bc4a9ce93f0071fd3c3401
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configuring grsecurity via sysctl tunables makes sense because building
a kernel has been decoupled from the NixOS module. Furthermore,
configuring grsecurity via sysctl is the only sane choice for binary
redistribution, lest users will have to re-build their own kernel every time
they want to change/test a tunable (e.g., to temporarily enable NixOS
containers).

This patch does two things:
- Provides a low-level "tunables" option which is mapped directly
  to a sequence of sysctl calls; and
- A new service which sets the tunables at startup.

The latter is needed because re-using the boot.sysctl facility cannot
work for grsecurity; changing sysctls causes that service to restart and
thus also attempt to re-set grsecurity tunables which will then cause a
failure/panic.

The new service attempts to ensure that the lock has in fact been toggled
and will fail otherwise. The main concern when using the sysctl interface
is entering multi-user without the lock being in effect, but if the attacker
is able to defeat this service she should also be able to do any number of
other things which would completely negate or circumvent grsecurity.

For people who need the extra bit of security, there's nothing that prevents
using a kernel without sysctl support and all options compiled-in (then, the
service will just not run).

The tunable option is quite low-level in that users will have to look up
which tunables exist on their own; in the future, we might provide high-level
options which modify tunables under the hood. For now it's an experts only
option.
---
 nixos/modules/security/grsecurity.nix | 60 ++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/security/grsecurity.nix b/nixos/modules/security/grsecurity.nix
index 605247f2e18b..015085bd983a 100644
--- a/nixos/modules/security/grsecurity.nix
+++ b/nixos/modules/security/grsecurity.nix
@@ -4,6 +4,11 @@ with lib;
 
 let
   cfg = config.security.grsecurity;
+
+  # Convert an attrset of grsecurity tunables to a sequence of sysctl
+  # calls. Use sysctl -e because sysctls may be compiled-in or disabled.
+  grsecSysctlFromAttrs = attrs: lib.concatStringsSep ";" (lib.mapAttrsFlatten (k: v:
+    "sysctl -e kernel.grsecurity.${k}=${toString v}") attrs);
 in
 {
   options = {
@@ -19,6 +24,18 @@ in
           utilities for PaX, and more.
         '';
       };
+      tunables = mkOption {
+        type = types.attrs;
+        default = {
+          chroot_caps = 0;
+          chroot_deny_chmod = 0;
+        };
+        description = ''
+          A set of grsecurity run-time tunables. Each attribute maps directly
+          to a corresponding sysctl tunable, without the "kernel.grsecurity"
+          prefix.
+        '';
+      };
 
       /*
       stable = mkOption {
@@ -251,22 +268,37 @@ in
       ];
     */
 
-    systemd.services.grsec-lock = mkIf cfg.config.sysctl {
-      description     = "grsecurity sysctl-lock Service";
-      requires        = [ "systemd-sysctl.service" ];
-      wantedBy        = [ "multi-user.target" ];
-      serviceConfig.Type = "oneshot";
-      serviceConfig.RemainAfterExit = "yes";
-      unitConfig.ConditionPathIsReadWrite = "/proc/sys/kernel/grsecurity/grsec_lock";
+    systemd.services.grsec-sysctl = let ctl = "/proc/sys/kernel/grsecurity/grsec_lock"; in {
+      requiredBy = [ "multi-user.target" ];
+
+      wants = [ "systemd-sysctl.service" ];
+      after = [ "systemd-sysctl.service" ];
+
+      path = [ pkgs.coreutils pkgs.procps ];
+
+      restartIfChanged = false;
+
       script = ''
-        locked=`cat /proc/sys/kernel/grsecurity/grsec_lock`
-        if [ "$locked" == "0" ]; then
-            echo 1 > /proc/sys/kernel/grsecurity/grsec_lock
-            echo grsecurity sysctl lock - enabled
-        else
-            echo grsecurity sysctl lock already enabled - doing nothing
-        fi
+        # Exit immediately if lock is already in effect
+        grep -Fq 1 ${ctl} && exit 0
+
+        ${grsecSysctlFromAttrs cfg.tunables}
+
+        # Lock
+        echo 1 > ${ctl}
+
+        # Ensure that grsec_lock was in fact toggled
+        grep -Fq 1 ${ctl}
       '';
+
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+      unitConfig = {
+        ConditionPathIsReadWrite = ctl;
+        DefaultDependencies = false;
+      };
     };
 
 #   systemd.services.grsec-learn = {
