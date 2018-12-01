From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/chrony: add flags to control initial boot time adjustment
Date: Sat, 01 Dec 2018 19:47:54 +0000
Message-ID: <51338.patch.e8f1f65aaf37@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338/commits/e8f1f65aaf37ae5ee503e9d7608f2073a63b9645
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, 'chronyc waitsync' waits forever which is clearly
unacceptable. Even then, it also takes a bit *too long* to do initial
adjustment checking; in particular it has a surprisingly long (~10s)
testing interval, which can delay things significantly.

By default, check 12 times with a 5 second interval before giving up --
yielding a 60 second initial boot-time adjustment timeout.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../services/networking/ntp/chrony.nix        | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index c41308f0cbc1..911659ff7663 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -25,6 +25,13 @@ let
   '';
 
   chronyFlags = "-n -m -u chrony -f ${configFile} ${toString cfg.extraFlags}";
+
+  chronyWaitSyncFlags = concatStringsSep " "
+    [ (toString cfg.bootAdjustmentOptions.maxTries)
+      (toString cfg.bootAdjustmentOptions.maxCorrection)
+      (toString cfg.bootAdjustmentOptions.maxSkew)
+      (toString cfg.bootAdjustmentOptions.interval)
+    ];
 in
 {
   options = {
@@ -56,6 +63,25 @@ in
         '';
       };
 
+      bootAdjustmentOptions = mkOption {
+        default = {
+          maxTries = 12;
+          maxCorrection = 0;
+          maxSkew = 0;
+          interval = 5;
+        };
+        description = ''
+          Parameters for initial boot-time synchronization. By default, once
+          Chrony starts at boot, it will attempt to do rapid adjustments of the
+          system time in order to get the clock within a measured threshold.
+          Once this has been achieved, the systemd service
+          <literal>time-sync.target</literal> will be activated. These
+          parameters control the timeout for waiting on initial NTP
+          synchronization. By default, Chrony will wait for 1 minute while
+          attempting to adjust the initial time at boot.
+        '';
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -131,7 +157,8 @@ in
         after    = [ "chronyd.service" ];
 
         serviceConfig =
-          { ExecStart = "${pkgs.chrony}/bin/chronyc waitsync";
+          { ExecStart = "${pkgs.chrony}/bin/chronyc waitsync ${chronyWaitSyncFlags}";
+
             Type = "oneshot";
             RemainAfterExit = "yes";
 
