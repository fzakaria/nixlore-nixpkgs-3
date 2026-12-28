From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/audiobookshelf: harden systemd service
Date: Mon, 28 Dec 2026 15:03:51 +0000
Message-ID: <608527.patch.a1b414278bac@nixpkgs.nixlore.dev>
In-Reply-To: <608527@nixpkgs.nixlore.dev>
References: <608527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608527/commits/a1b414278bacd6f8b02f17fa97866c06b2683dee
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 .../services/web-apps/audiobookshelf.nix      | 34 +++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..ceca565941b9 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -50,6 +50,8 @@
   - Rebuild existing containers with `--ssh` to authorize the new key, and update scripts that read the key from the old path `/tmp/extra-container-ssh`.
   - Before rebuilding a container that set `extra.enableSSH = true` and was built without `--ssh`, check it for unknown keys as described in the [changelog](https://github.com/extra-container/extra-container/blob/v1.1.0/CHANGELOG.md).
 
+- The [audiobookshelf](#opt-services.audiobookshelf.enable) systemd service has been security hardened. If you are storing/accessing data in `/home`, you will need to set `systemd.services.audiobookshelf.serviceConfig.ProtectHome = lib.mkForce false;` in your configuration.
+
 - `services.wiki-js.package` has been added and must be explicity set if `system.stateVersion` is older than 27.05, otherwise it defaults to `wiki-js_3`
 
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
index d72bdd95ad60..1ddd99e139c5 100644
--- a/nixos/modules/services/web-apps/audiobookshelf.nix
+++ b/nixos/modules/services/web-apps/audiobookshelf.nix
@@ -71,6 +71,40 @@ in
         WorkingDirectory = "/var/lib/${cfg.dataDir}";
         ExecStart = "${cfg.package}/bin/audiobookshelf --host ${cfg.host} --port ${toString cfg.port}";
         Restart = "on-failure";
+
+        # Hardening
+        CapabilityBoundingSet = [ "" ];
+        DeviceAllow = [ "" ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # required by V8 JIT
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "full";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
       };
     };
 
