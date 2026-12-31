From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/doc/rl-2705: update the zitadel entry
Date: Thu, 31 Dec 2026 20:53:50 +0000
Message-ID: <609953.patch.1896cc5d6a45@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/1896cc5d6a451de419e28daf127389fdaaf6a2db
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205350.nSHUXCG_D9Um_a01LA8bukmvAbBZU_Molkky6RdG_zo@z>

Assisted-by: Claude Code (Claude Fable 5.2)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 5124c8a63d93..d2d60bcac0df 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -64,11 +64,11 @@
 
 - [`services.userborn`](#opt-services.userborn.enable) now stores `previous-userborn.json` in [`services.userborn.passwordFilesLocation`](#opt-services.userborn.passwordFilesLocation) instead of `/var/lib/userborn`. This avoids a shutdown ordering cycle when `/var` or `/var/lib` is a separate mount. With [`users.mutableUsers`](#opt-users.mutableUsers) enabled, move the file to the new location before switching, otherwise users removed from the configuration in that same switch are not disabled. On systems that migrated from `update-users-groups.pl`, keep `/var/lib/userborn` or remove `/var/lib/nixos/uid-map` as well, otherwise the legacy state import can run once more.
 
-- `zitadel` was updated from 2.71.7 to 4.22.0. Back up the database before upgrading: the service migrates it at startup, and going back to 2.71.7 requires restoring the backup. See the [3.0.0](https://github.com/zitadel/zitadel/releases/tag/v3.0.0) and [4.0.0](https://github.com/zitadel/zitadel/releases/tag/v4.0.0) release notes for all breaking changes. The most relevant ones:
+- `zitadel` was updated from 2.71.7 to 4.23.2. Back up the database before upgrading: the service migrates it at startup, and going back to 2.71.7 requires restoring the backup. Upstream supports the upgrade from 2.71 to 4.x only by way of 3.4.x, which is not packaged. The package carries a patch that lets a database created by 2.71 migrate directly. The module shows a warning about the migration on systems with a [](#opt-system.stateVersion) older than 27.05. Set [](#opt-services.zitadel.package) to silence the warning. See the [3.0.0](https://github.com/zitadel/zitadel/releases/tag/v3.0.0) and [4.0.0](https://github.com/zitadel/zitadel/releases/tag/v4.0.0) release notes for all breaking changes. The most relevant ones:
   - CockroachDB is no longer supported. Migrate to PostgreSQL with [`zitadel mirror`](https://zitadel.com/docs/self-hosting/manage/cli/mirror) before upgrading.
   - ZITADEL is now licensed under the AGPL-3.0-only.
-  - New instances use the separate Login V2 application by default, which is not packaged. The module therefore keeps new instances on the built-in Login V1 by setting `DefaultInstance.Features.LoginV2.Required` in [](#opt-services.zitadel.settings) to `false`. Existing instances keep their login.
-  - ZITADEL now sends anonymized usage data to `zitadel.com` by default. The module turns this off by setting `ServicePing.Enabled` in [](#opt-services.zitadel.settings) to `false`. Set it to `true` to send the data.
+  - New instances use the separate Login V2 application by default. It is packaged as `zitadel-login`. Enable it with [](#opt-services.zitadel.login.enable). Without it, the module keeps new instances on the built-in Login V1 by setting `DefaultInstance.Features.LoginV2.Required` in [](#opt-services.zitadel.settings) to `false`. Existing instances keep their login.
+  - ZITADEL now sends anonymized usage data to `zitadel.com` by default. The module turns the reporting off by setting `ServicePing.Enabled` in [](#opt-services.zitadel.settings) to `false`. Set it to `true` to send the data.
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
