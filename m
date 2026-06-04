From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/release-notes: document nixos-init activate changes
Date: Thu, 04 Jun 2026 11:17:18 +0000
Message-ID: <527922.patch.7a9e77f50d3e@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/7a9e77f50d3eaa75d4264ef862d03ada933909ac
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 29e99afae922..985432287658 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -56,6 +56,10 @@
 
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
 
+- The core system activation steps (`/run/current-system`, `/bin/sh`, `/usr/bin/env`, the kernel modprobe and firmware paths) are now performed by `nixos-init` instead of `system.activationScripts` snippets. As a result, `/run/current-system` already points at the *new* generation while activation scripts run. Scripts that need the previous generation can read it from the exported `$oldSystemConfig` variable, but the recommended replacement for the common closure-diff pattern (`nvd`, `nix store diff-closures`) is [`system.preSwitchChecks`](#opt-system.preSwitchChecks), where `/run/current-system` still points at the old generation and `$1` is the new toplevel. `system.activationScripts` is deprecated.
+
+- Configurations that previously suppressed the `/bin/sh` or `/usr/bin/env` symlinks via `system.activationScripts.binsh = lib.mkForce ""` or `system.activationScripts.usrbinenv = lib.mkForce ""` (typically appliance images with a read-only `/usr`, or filesystems that provide `/bin` themselves) must now set `environment.createBinSh = false` or `environment.createUsrBinEnv = false` instead. Likewise, forcing `system.activationScripts.modprobe` or `system.activationScripts.udevd` to `""` no longer keeps the kernel's modprobe or firmware path from being set. Use [](#opt-boot.modprobeConfig.enable) or [](#opt-boot.kernel.enable) instead.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `webdav` has updated to v6 with breaking configuration changes. Please view the [release notes](https://github.com/hacdias/webdav/releases/tag/v6.0.0).
