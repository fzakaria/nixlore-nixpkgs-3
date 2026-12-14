From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/doc/rl-2705: mention zitadel 4 upgrade
Date: Mon, 14 Dec 2026 23:16:05 +0000
Message-ID: <602551.patch.d9e8dff01502@nixpkgs.nixlore.dev>
In-Reply-To: <602551@nixpkgs.nixlore.dev>
References: <602551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602551/commits/d9e8dff0150284845aeaaf5e337bfb9f9bf01685
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214231605.2Amw2xT8oKB72hZ3qdE4UJr3S88ywrG5SNfWYgNYwhc@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 007b6522bfe4..f0ad3324f232 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -27,6 +27,12 @@
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
   For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
 
+- `zitadel` was updated from 2.71.7 to 4.22.0. Back up the database before upgrading: the service migrates it at startup, and going back to 2.71.7 requires restoring the backup. See the [3.0.0](https://github.com/zitadel/zitadel/releases/tag/v3.0.0) and [4.0.0](https://github.com/zitadel/zitadel/releases/tag/v4.0.0) release notes for all breaking changes. The most relevant ones:
+  - CockroachDB is no longer supported. Migrate to PostgreSQL with [`zitadel mirror`](https://zitadel.com/docs/self-hosting/manage/cli/mirror) before upgrading.
+  - ZITADEL is now licensed under the AGPL-3.0-only.
+  - New instances use the separate Login V2 application by default, which is not packaged. The module therefore keeps new instances on the built-in Login V1 by setting `DefaultInstance.Features.LoginV2.Required` in [](#opt-services.zitadel.settings) to `false`. Existing instances keep their login.
+  - ZITADEL now sends anonymized usage data to `zitadel.com` by default. The module turns this off by setting `ServicePing.Enabled` in [](#opt-services.zitadel.settings) to `false`. Set it to `true` to send the data.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
