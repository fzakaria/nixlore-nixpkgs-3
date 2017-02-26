From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration: don't try to figure out active targets ourselves
Date: Sun, 26 Feb 2017 20:08:34 +0000
Message-ID: <23224.patch.57771822195e@nixpkgs.nixlore.dev>
In-Reply-To: <23224@nixpkgs.nixlore.dev>
References: <23224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23224/commits/57771822195e7255dec98656b3e747284280c277
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead we use default.target, which mostly has the same behavior, but allows
us to start up new services during boot, as needed by amazon-init (and presumably
cloud-init if people used it much for NixOS). See here for more info:
https://github.com/NixOS/nixpkgs/issues/23221
---
 .../activation/switch-to-configuration.pl     | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index ca7932a3c5cd..9d934e5237dd 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -164,21 +164,6 @@ while (my ($unit, $state) = each %{$activePrev}) {
         elsif ($unit =~ /\.target$/) {
             my $unitInfo = parseUnit($newUnitFile);
 
-            # Cause all active target units to be restarted below.
-            # This should start most changed units we stop here as
-            # well as any new dependencies (including new mounts and
-            # swap devices).  FIXME: the suspend target is sometimes
-            # active after the system has resumed, which probably
-            # should not be the case.  Just ignore it.
-            if ($unit ne "suspend.target" && $unit ne "hibernate.target" && $unit ne "hybrid-sleep.target") {
-                unless (boolIsTrue($unitInfo->{'RefuseManualStart'} // "no")) {
-                    $unitsToStart{$unit} = 1;
-                    recordUnit($startListFile, $unit);
-                    # Don't spam the user with target units that always get started.
-                    $unitsToFilter{$unit} = 1;
-                }
-            }
-
             # Stop targets that have X-StopOnReconfiguration set.
             # This is necessary to respect dependency orderings
             # involving targets: if unit X starts after target Y and
@@ -403,8 +388,12 @@ if (scalar(keys %unitsToRestart) > 0) {
     unlink($restartListFile);
 }
 
-# Start all active targets, as well as changed units we stopped above.
-# The latter is necessary because some may not be dependencies of the
+# Start default.target asynchronously (since we might be running while it
+# starts), which starts all active targets for us.
+system("@systemd@/bin/systemctl", "start", "--no-block", "default.target") == 0 or $res = 4;
+
+# Also start any changed units we stopped above.
+# This is necessary because some may not be dependencies of the
 # targets (i.e., they were manually started).  FIXME: detect units
 # that are symlinks to other units.  We shouldn't start both at the
 # same time because we'll get a "Failed to add path to set" error from
