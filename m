From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] nixos/doc/rl-2705: mention zitadel 4 upgrade
Date: Thu, 31 Dec 2026 20:53:41 +0000
Message-ID: <609953.patch.6986f96537b2@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/6986f96537b2bf837781333cee1ac8c6fd194579
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205341.I-LBWfi6xEtGZqtbF7dF8li6F5urOu9qBmmpL5IFPXU@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..5124c8a63d93 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -64,6 +64,12 @@
 
 - [`services.userborn`](#opt-services.userborn.enable) now stores `previous-userborn.json` in [`services.userborn.passwordFilesLocation`](#opt-services.userborn.passwordFilesLocation) instead of `/var/lib/userborn`. This avoids a shutdown ordering cycle when `/var` or `/var/lib` is a separate mount. With [`users.mutableUsers`](#opt-users.mutableUsers) enabled, move the file to the new location before switching, otherwise users removed from the configuration in that same switch are not disabled. On systems that migrated from `update-users-groups.pl`, keep `/var/lib/userborn` or remove `/var/lib/nixos/uid-map` as well, otherwise the legacy state import can run once more.
 
+- `zitadel` was updated from 2.71.7 to 4.22.0. Back up the database before upgrading: the service migrates it at startup, and going back to 2.71.7 requires restoring the backup. See the [3.0.0](https://github.com/zitadel/zitadel/releases/tag/v3.0.0) and [4.0.0](https://github.com/zitadel/zitadel/releases/tag/v4.0.0) release notes for all breaking changes. The most relevant ones:
+  - CockroachDB is no longer supported. Migrate to PostgreSQL with [`zitadel mirror`](https://zitadel.com/docs/self-hosting/manage/cli/mirror) before upgrading.
+  - ZITADEL is now licensed under the AGPL-3.0-only.
+  - New instances use the separate Login V2 application by default, which is not packaged. The module therefore keeps new instances on the built-in Login V1 by setting `DefaultInstance.Features.LoginV2.Required` in [](#opt-services.zitadel.settings) to `false`. Existing instances keep their login.
+  - ZITADEL now sends anonymized usage data to `zitadel.com` by default. The module turns this off by setting `ServicePing.Enabled` in [](#opt-services.zitadel.settings) to `false`. Set it to `true` to send the data.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `webdav` has updated to v6 with breaking configuration changes. Please view the [release notes](https://github.com/hacdias/webdav/releases/tag/v6.0.0).
