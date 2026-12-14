From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/doc/rl-2705: mention zitadel 4 upgrade
Date: Mon, 14 Dec 2026 23:16:05 +0000
Message-ID: <602551.patch.7aa783850dd8@nixpkgs.nixlore.dev>
In-Reply-To: <602551@nixpkgs.nixlore.dev>
References: <602551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602551/commits/7aa783850dd894b987b6a90ed860a8de2a1b6845
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..4267d4d01d09 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -54,6 +54,12 @@
 
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
 
+- `zitadel` was updated from 2.71.7 to 4.22.0. Back up the database before upgrading: the service migrates it at startup, and going back to 2.71.7 requires restoring the backup. See the [3.0.0](https://github.com/zitadel/zitadel/releases/tag/v3.0.0) and [4.0.0](https://github.com/zitadel/zitadel/releases/tag/v4.0.0) release notes for all breaking changes. The most relevant ones:
+  - CockroachDB is no longer supported. Migrate to PostgreSQL with [`zitadel mirror`](https://zitadel.com/docs/self-hosting/manage/cli/mirror) before upgrading.
+  - ZITADEL is now licensed under the AGPL-3.0-only.
+  - New instances use the separate Login V2 application by default, which is not packaged. The module therefore keeps new instances on the built-in Login V1 by setting `DefaultInstance.Features.LoginV2.Required` in [](#opt-services.zitadel.settings) to `false`. Existing instances keep their login.
+  - ZITADEL now sends anonymized usage data to `zitadel.com` by default. The module turns this off by setting `ServicePing.Enabled` in [](#opt-services.zitadel.settings) to `false`. Set it to `true` to send the data.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `webdav` has updated to v6 with breaking configuration changes. Please view the [release notes](https://github.com/hacdias/webdav/releases/tag/v6.0.0).
