From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] hans, nixos/hans: add release notes
Date: Tue, 15 Dec 2026 18:48:32 +0000
Message-ID: <602901.patch.3a99cdbd6e15@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/3a99cdbd6e151c58beb89eea06644137bc0c7745
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 doc/release-notes/rl-2705.section.md              | 5 +++++
 nixos/doc/manual/release-notes/rl-2705.section.md | 6 ++++++
 2 files changed, 11 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..69343f1afd0b 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -19,6 +19,11 @@
   It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
 
+- `hans` has been updated from 1.1 to 2.0.0, a rewrite in Rust that stays compatible with 1.1 clients and servers.
+  A passphrase is now required. It is now passed with `--passphrase-file` or the `HANS_PASSPHRASE` environment variable instead of `-p`.
+  `-s` now requires a network address ending in `.0`.
+  See the [changelog](https://github.com/friedrich/hans/blob/v2.0.0/CHANGES).
+
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 6eb169281d8c..6f4627d82b55 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -72,6 +72,12 @@
   `PLAYWRIGHT_DRIVER_URL` requests stealth and ad blocking, and no longer passes `--disable-web-security`.
   If you override `virtualisation.oci-containers.containers.changedetection-io-playwright.image` or its `environment`, check your overrides against the [browserless 2 migration guide](https://github.com/browserless/browserless/blob/main/MIGRATION-2.0.md#docker).
 
+- `hans` was updated to 2.0.0, a rewrite in Rust. The `services.hans` module changed with it:
+
+  - [](#opt-services.hans.server.passwordFile) and [](#opt-services.hans.clients._name_.passwordFile) are now required, since Hans 2.0.0 needs a passphrase.
+  - `server.ip` is renamed to `server.network`, which must now end in `.0`, and `server.respondToSystemPings` to `server.respondToPings`.
+  - `extraArgs`, a list of command-line arguments, replaces the string `extraConfig`.
+
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
