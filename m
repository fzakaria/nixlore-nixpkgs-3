From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/systemd/tmpfiles: reapply rules on every switch
Date: Thu, 31 Dec 2026 01:29:32 +0000
Message-ID: <609670.patch.364a81418a57@nixpkgs.nixlore.dev>
In-Reply-To: <609670@nixpkgs.nixlore.dev>
References: <609670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609670/commits/364a81418a5707122965e4f4e4f0207204112484
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before NixOS 24.05, every switch ran systemd-tmpfiles. Since
e6b66f08a532, a switch only does so if the rules changed or if it is the
first one after a boot. If something else deletes or changes a path
covered by a rule, later switches leave it that way until the rules
change or the system reboots.

For example, activation resets the mode of home directories, which can
make ACLs set on them by a rule ineffective.

Use `partOf` to restart the service together with
sysinit-reactivation.target, which every switch restarts.

Closes: #365584
Closes: #538078
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 5 +++++
 nixos/modules/system/boot/systemd/tmpfiles.nix    | 2 +-
 nixos/tests/sysinit-reactivation.nix              | 8 +++++++-
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 154e9057eb7f..3055d3e9d7fc 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -135,6 +135,11 @@
 
 - [](#opt-services.bootvine.kmscon.enable) runs bootvine inside kmscon in the initrd, in stage 2 and at shutdown, so it draws with a TrueType font from [](#opt-services.kmscon.config) and [](#opt-fonts.packages). It defaults to [](#opt-services.kmscon.enable).
 
+- Every switch now reapplies tmpfiles rules.
+  Since NixOS 24.05, a switch had only done so if the rules had changed or if it was the first one after a boot.
+  Rules that delete or overwrite files, such as those of type `R`, `D` and `f+`, now also run on every switch.
+  Add the `!` modifier described in {manpage}`tmpfiles.d(5)` to restrict a rule to boot.
+
 - Cinnamon has been updated to 6.8, please check the [upstream announcement](https://www.linuxmint.com/rel_adrien_whatsnew.php) for more details.
   - The software rendering session (cinnamon2d) has been removed.
   - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 69d1628c85f0..cff071c577a8 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -266,7 +266,7 @@ in
         "shutdown.target"
       ];
       conflicts = [ "shutdown.target" ];
-      restartTriggers = [ config.environment.etc."tmpfiles.d".source ];
+      partOf = [ "sysinit-reactivation.target" ];
 
       unitConfig.DefaultDependencies = false;
 
diff --git a/nixos/tests/sysinit-reactivation.nix b/nixos/tests/sysinit-reactivation.nix
index d019fbc012f4..22fae237d9a0 100644
--- a/nixos/tests/sysinit-reactivation.nix
+++ b/nixos/tests/sysinit-reactivation.nix
@@ -1,6 +1,7 @@
-# This runs to two scenarios but in one tests:
+# This runs three scenarios in one test:
 # - A post-sysinit service needs to be restarted AFTER tmpfiles was restarted.
 # - A service needs to be restarted BEFORE tmpfiles is restarted
+# - tmpfiles rules need to be reapplied even if they did not change
 
 { lib, ... }:
 
@@ -120,5 +121,10 @@ in
 
       switch("third")
       machine.succeed("test -e /run/third-created-by-post-sysinit")
+
+      with subtest("Unchanged tmpfiles rules are reapplied"):
+        machine.succeed("rm /run/third-needed-by-pre-sysinit-after-tmpfiles")
+        switch("third")
+        machine.succeed("test -e /run/third-needed-by-pre-sysinit-after-tmpfiles")
     '';
 }
