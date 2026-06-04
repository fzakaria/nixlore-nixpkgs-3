From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nixos/release-notes: document nixos-init activate changes
Date: Thu, 04 Jun 2026 11:17:20 +0000
Message-ID: <527922.patch.cabda2910460@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/cabda29104600884e3216f1afaa5f354602c9edb
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 51392f0dee79..7bfe10e993e8 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -54,6 +54,10 @@
 
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
 
+- The core system activation steps (`/run/current-system`, `/bin/sh`, `/usr/bin/env`, the kernel modprobe and firmware paths) are now performed by `nixos-init` instead of `system.activationScripts` snippets. As a result, `/run/current-system` already points at the *new* generation while activation scripts run. Scripts that need the previous generation can read it from the exported `$oldSystemConfig` variable, but the recommended replacement for the common closure-diff pattern (`nvd`, `nix store diff-closures`) is [`system.preSwitchChecks`](#opt-system.preSwitchChecks), where `/run/current-system` still points at the old generation and `$1` is the new toplevel. `system.activationScripts` is deprecated.
+
+- Configurations that previously suppressed the `/bin/sh` or `/usr/bin/env` symlinks via `system.activationScripts.binsh = lib.mkForce ""` or `system.activationScripts.usrbinenv = lib.mkForce ""` (typically appliance images with a read-only `/usr`, or filesystems that provide `/bin` themselves) must now set `environment.createBinSh = false` or `environment.createUsrBinEnv = false` instead.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
