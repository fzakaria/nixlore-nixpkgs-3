From: "Kevin Stone" <1234915+kevinastone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cage: drop leaked PAM capabilities in ExecStart
Date: Tue, 22 Dec 2026 05:00:40 +0000
Message-ID: <605855.patch.f19c086096db@nixpkgs.nixlore.dev>
In-Reply-To: <605855@nixpkgs.nixlore.dev>
References: <605855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605855/commits/f19c086096db239986d8ba4c76377fb5e5a92df7
X-GitHub-Login: kevinastone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/cage.nix |  3 ++-
 nixos/tests/cage.nix                    | 22 +++++++++++++++++++++-
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
index a18044fb6fd4..adce37663b4b 100644
--- a/nixos/modules/services/wayland/cage.nix
+++ b/nixos/modules/services/wayland/cage.nix
@@ -86,7 +86,8 @@ in
       unitConfig.ConditionPathExists = "/dev/tty1";
       serviceConfig = {
         ExecStart = ''
-          ${cfg.package}/bin/cage \
+          ${pkgs.util-linux}/bin/setpriv --inh-caps -all --ambient-caps -all -- \
+            ${cfg.package}/bin/cage \
             ${escapeShellArgs cfg.extraArguments} \
             -- ${cfg.program}
         '';
diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
index fa0c8125862d..4fd29e4386ac 100644
--- a/nixos/tests/cage.nix
+++ b/nixos/tests/cage.nix
@@ -17,7 +17,12 @@
       services.cage = {
         enable = true;
         user = "alice";
-        program = "${pkgs.xterm}/bin/xterm";
+        program = pkgs.writeShellScript "cage-test-program" ''
+          grep '^Cap' /proc/self/status > /tmp/cage-caps
+          ${pkgs.bubblewrap}/bin/bwrap --ro-bind / / true > /tmp/cage-bwrap.log 2>&1
+          echo $? > /tmp/cage-bwrap.rc
+          exec ${pkgs.xterm}/bin/xterm
+        '';
       };
 
       # Need to switch to a different GPU driver than the default one (-vga std) so that Cage can launch:
@@ -38,5 +43,20 @@
           machine.wait_until_succeeds("pgrep xterm")
           machine.wait_for_text("alice@machine")
           machine.screenshot("screen")
+
+      with subtest("Verify no capabilities are leaked to cage or its children"):
+          cage_pid = machine.succeed("systemctl show -p MainPID --value cage-tty1.service").strip()
+          for status_cmd in (f"grep '^Cap' /proc/{cage_pid}/status", "cat /tmp/cage-caps"):
+              caps = {
+                  k: v.strip()
+                  for line in machine.succeed(status_cmd).splitlines()
+                  for k, v in [line.split(":", 1)]
+              }
+              for cap in ("CapInh", "CapPrm", "CapEff", "CapAmb"):
+                  assert int(caps[cap], 16) == 0, f"Expected {cap} to be 0, got {caps[cap]}"
+
+          bwrap_rc = int(machine.succeed("cat /tmp/cage-bwrap.rc").strip())
+          bwrap_log = machine.succeed("cat /tmp/cage-bwrap.log")
+          assert bwrap_rc == 0, f"bwrap failed (rc={bwrap_rc}): {bwrap_log}"
     '';
 }
