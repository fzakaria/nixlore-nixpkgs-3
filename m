From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/chrony: add flag to skip initial boot time adjustment
Date: Sat, 01 Dec 2018 19:47:55 +0000
Message-ID: <51338.patch.b4b737a6284d@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338/commits/b4b737a6284dec2104ddc757f6dfbdfd9c490bb5
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In certain scenarios running Chrony, chronyc waitsync will never return
or will erroneously timeout while performing the initial boot
adjustment. In cases like this, and maybe some other strange, advanced
scenarios, it may be useful to not wait on the initial boot time
adjustment.

The most apparent reason for this that I have encountered is that
'chronyc waitsync' apparently does not understand 'local stratum'
directives, which are used to run local NTP daemons that are
disconnected from any servers/reference clocks (e.g. in an offline
network). In this case, 'waitsync' apparently never returns even though
the clock is synchronized vacuously. But even if this was handled
'correctly' -- in these cases, there is no need to wait on initial
synchronization anyway.

The most useful application of this feature currently is for NixOS
tests: this allows us to run NixOS tests that run NTP daemon nodes
(disconnected from any network/physical clock), which other nodes can
synchronize to.

(It's unclear to me if 'waitsync' not immediately returning in these
cases of offline 'local stratum' servers is a bug or intended behavior.)

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/modules/services/networking/ntp/chrony.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 911659ff7663..1039f362cc76 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -82,6 +82,17 @@ in
         '';
       };
 
+      skipInitialAdjustment = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          If set to <literal>true</literal>, then the default NTP adjustment at
+          boot will be skipped. This is useful in some advanced situations,
+          such as using a 'local stratum' clock in offline networks, where
+          <literal>chronyc waitsync</literal> may never return.
+        '';
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -157,7 +168,10 @@ in
         after    = [ "chronyd.service" ];
 
         serviceConfig =
-          { ExecStart = "${pkgs.chrony}/bin/chronyc waitsync ${chronyWaitSyncFlags}";
+          { ExecStart =
+              if cfg.skipInitialAdjustment
+                then "${pkgs.coreutils}/bin/true"
+                else "${pkgs.chrony}/bin/chronyc waitsync ${chronyWaitSyncFlags}";
 
             Type = "oneshot";
             RemainAfterExit = "yes";
