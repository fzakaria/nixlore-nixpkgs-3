From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/accountsservice: sandbox accounts-daemon when users are immutable
Date: Tue, 24 Nov 2026 16:11:37 +0000
Message-ID: <592634.patch.05681c65fe71@nixpkgs.nixlore.dev>
In-Reply-To: <592634@nixpkgs.nixlore.dev>
References: <592634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592634/commits/05681c65fe71c75881f5f3699068a27309e75722
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream unit gives the daemon write access to `/etc` and the home folders, and every capability, for the shadow tools it runs. With `users.mutableUsers = false`, our patch rejects every method that runs these tools.

Now we remove write access to `/etc` and the home folders, keep only `CAP_SETUID` and `CAP_SETGID` for reading icons as the caller, and add `NoNewPrivileges`, a system call filter and protection for the clock, hostname and kernel logs.

The score in `systemd-analyze security` drops from 5.5 MEDIUM to 1.7 OK. Systems with mutable users are unchanged.

Assisted-By: Claude Code Opus 5.5
---
 .../services/desktops/accountsservice.nix     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/services/desktops/accountsservice.nix b/nixos/modules/services/desktops/accountsservice.nix
index a86b90eb3e89..a12b792e7226 100644
--- a/nixos/modules/services/desktops/accountsservice.nix
+++ b/nixos/modules/services/desktops/accountsservice.nix
@@ -54,6 +54,30 @@
         (
           lib.optionalAttrs (!config.users.mutableUsers) {
             environment.NIXOS_USERS_PURE = "true";
+
+            # The upstream unit grants write access to /etc and /home for the shadow tools.
+            # Disable-methods-that-change-files-in-etc.patch rejects every method that runs them.
+            serviceConfig = {
+              ReadWritePaths = [ "" ];
+              ProtectHome = "read-only";
+              # SetIconFile reads the icon as the calling user.
+              CapabilityBoundingSet = [
+                "CAP_SETUID"
+                "CAP_SETGID"
+              ];
+              NoNewPrivileges = true;
+              RestrictSUIDSGID = true;
+              ProtectClock = true;
+              ProtectHostname = true;
+              ProtectKernelLogs = true;
+              SystemCallFilter = [
+                ""
+                "@system-service"
+                "~@privileged @resources"
+                "@setuid"
+              ];
+              SystemCallErrorNumber = "EPERM";
+            };
           }
         );
   };
