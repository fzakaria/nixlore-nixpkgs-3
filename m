From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] nixos/parallels-guest: fix prlcc lifecycle and remove duplicate prlshprint
Date: Sun, 11 Jan 2026 05:18:02 +0000
Message-ID: <478929.patch.260327626203@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/26032762620378838b28a0b30f09b74445031f42
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix several systemd unit issues in `hardware.parallels`:

- Add `after` and `partOf` `graphical-session.target` to `prlcc.service`
  so `prlcc` (and its spawned `prlcp`/`prldnd` helpers) does not race
  ahead of the graphical session or outlive session teardown.
- Guard `prlcc.service` with `ConditionUser=!@system` and
  `ConditionEnvironment=!XDG_SESSION_CLASS=greeter` so display manager
  greeters (including GDM's `gdm-greeter` running on non-system UIDs) do
  not run desktop integration helpers on the login screen or hold
  Parallels' graphical console ownership across login.
- Set `KillMode=mixed` on `prlcc.service` so `prlcc` terminates its own
  helpers before systemd kills leftovers, avoiding Wayland cleanup
  crashes when helpers receive SIGTERM concurrently.
- Set `TimeoutStopSec=5s` on `prlcc.service` to bound session teardown
  and shutdown delays when `prlcc` hangs releasing graphical console
  ownership instead of hitting the 90s default.
- Remove the duplicate `prlshprint.service` (as `prltoolsd` already
  spawns `./prlshprint`) and add soft `after = [ "cups.service" ]`
  ordering to `prltoolsd.service`.
- Remove the unused deprecated `PIDFile=/var/run/prltoolsd.pid` from
  foreground (`-f`) `prltoolsd.service`.

Assisted-by: Oh My Pi (Gemini 4 Neon, GPT-6.3 Astra)
---
 .../virtualisation/parallels-guest.nix        | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
index dd3d4665db36..de10a650d6e0 100644
--- a/nixos/modules/virtualisation/parallels-guest.nix
+++ b/nixos/modules/virtualisation/parallels-guest.nix
@@ -57,6 +57,7 @@ in
     systemd.services.prltoolsd = {
       description = "Parallels Tools Service";
       wantedBy = [ "multi-user.target" ];
+      after = [ "cups.service" ];
       # prltoolsd mount scripts invoke coreutils (tail, mkdir, chmod)
       # and gnused (sed) without inheriting the service PATH in all
       # code paths. Make them available alongside prl-tools.
@@ -67,18 +68,6 @@ in
       ];
       serviceConfig = {
         ExecStart = "${prl-tools}/bin/prltoolsd -f";
-        PIDFile = "/var/run/prltoolsd.pid";
-        WorkingDirectory = "${prl-tools}/bin";
-      };
-    };
-
-    systemd.services.prlshprint = {
-      description = "Parallels Printing Tool";
-      wantedBy = [ "multi-user.target" ];
-      bindsTo = [ "cups.service" ];
-      path = [ prl-tools ];
-      serviceConfig = {
-        ExecStart = "${prl-tools}/bin/prlshprint";
         WorkingDirectory = "${prl-tools}/bin";
       };
     };
@@ -86,10 +75,27 @@ in
     systemd.user.services.prlcc = {
       description = "Parallels Control Center";
       wantedBy = [ "graphical-session.target" ];
+      after = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
       path = [ prl-tools ];
+      unitConfig = {
+        # Do not start desktop integration tools in display manager greeters
+        # (including greeters using non-system UIDs such as GDM's gdm-greeter),
+        # which would expose host clipboard/DnD on the login screen and hold
+        # Parallels' graphical console ownership across login.
+        ConditionUser = "!@system";
+        ConditionEnvironment = "!XDG_SESSION_CLASS=greeter";
+      };
       serviceConfig = {
         ExecStart = "${prl-tools}/bin/prlcc";
         WorkingDirectory = "${prl-tools}/bin";
+        # Let prlcc terminate its helper processes (prlcp, prldnd, prlshprof)
+        # itself before systemd kills leftovers, avoiding Wayland cleanup
+        # crashes when helpers are signaled concurrently.
+        KillMode = "mixed";
+        # prlcc can hang while releasing graphical console ownership during
+        # session teardown; cap the stop wait instead of hitting the 90s default.
+        TimeoutStopSec = "5s";
       };
     };
   };
