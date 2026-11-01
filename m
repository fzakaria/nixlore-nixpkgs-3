From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mautrix-telegram: 26.09 -> 26.11
Date: Sun, 01 Nov 2026 14:10:07 +0000
Message-ID: <581772.patch.4e5d77b21fd4@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/4e5d77b21fd4ad622aabdb351bb06dd073e56598
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 doc/release-notes/rl-2705.section.md          |  5 +++--
 .../services/matrix/mautrix/telegram.md       | 21 ++++++++++++-------
 pkgs/by-name/ma/mautrix-telegram/package.nix  |  8 +++----
 3 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index c5cd04ead95d..7fc5f06fcf69 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -46,9 +46,10 @@
 
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
 
-- `mautrix-telegram` 26.09 replaces the Python bridge (0.15.3) with the Go rewrite.
+- `mautrix-telegram` 26.11 replaces the Python bridge (0.15.3) with the Go rewrite.
   To keep an existing bridge, stop the Python bridge and back up its database, configuration, and appservice registration.
-  Run 26.09 against the existing database to migrate it. Check the migrated configuration and verify the bridge works.
+  Run an intermediate Go release ([26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), for example) against the existing database to migrate it. Check the migrated configuration and verify the bridge works before upgrading to 26.11.
+  Do not point 26.11 directly at the Python database: [upstream removed the migration in 26.10](https://github.com/mautrix/telegram/releases/tag/v0.2610.0).
   Migrating the bridge database does not delete messages from Telegram or from existing Matrix rooms. For a Telegram group that is not a supergroup, only one bridged user keeps the original portal room; other users get new rooms that do not inherit the original room history.
   Starting with an empty bridge database instead loses the links between existing Matrix rooms and Telegram chats.
   The old relaybot is not migrated. See the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0) for relay setup and changes to group portals and management rooms.
diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
index 3004926ed852..f6745975ee9d 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.md
+++ b/nixos/modules/services/matrix/mautrix/telegram.md
@@ -24,15 +24,20 @@ and `settings.homeserver.domain` if the defaults do not match your homeserver.
 
 ## Migrate from the Python bridge {#module-services-mautrix-telegram-migrate}
 
-Stop the Python bridge and back up its database, configuration, and appservice
-registration. Update the NixOS settings before running the packaged Go bridge
-(26.09) against the existing database to migrate it.
+Go releases starting with 26.10 cannot migrate the Python database.
 
-Use `settings.network` for MTProto credentials and `settings.database` for the
-database connection. Preserve the original encryption pickle key if encryption
-was enabled. The Go module uses `config.yaml`, not the old `config.json`.
-Archive the old configuration securely after verifying the migration; moving it
-does not migrate the database.
+1. Stop the Python bridge and back up its database, configuration, and
+   appservice registration.
+2. Run an intermediate Go release, such as
+   [26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), against
+   the existing database to migrate it.
+3. Verify that the intermediate release works with the migrated database.
+4. Port the migrated settings to NixOS. Use `settings.network` for MTProto
+   credentials and `settings.database` for the database connection. Preserve
+   the original encryption pickle key if encryption was enabled.
+5. Archive the old `config.json` securely. The Go module uses `config.yaml`;
+   archiving the old configuration does not migrate the database.
+6. Start the packaged bridge (26.11) with the migrated database.
 
 Existing Telegram and Matrix messages are not erased by migration. In a
 multi-user bridge, only one user keeps the original portal for a Telegram group
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 856de0b9f6f0..f82639f289e4 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -10,8 +10,8 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "26.09";
-  tag = "v0.2609.0";
+  version = "26.11";
+  tag = "v0.2611.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,10 +20,10 @@ buildGoModule (finalAttrs: {
     owner = "mautrix";
     repo = "telegram";
     inherit (finalAttrs) tag;
-    hash = "sha256-M8kQap14MRh3tlqOe7JxLkJlsNsJY/COztv0AqvdgF0=";
+    hash = "sha256-z3jfjQyh47scBjHNThLn5DluSSS4fT21NAibWyD5Iqc=";
   };
 
-  vendorHash = "sha256-qW/v/QmhQRF2SAMUNXE2mfVGVEp+DU3gESWVRKHqfGM=";
+  vendorHash = "sha256-byvTXR7gy6b/TIVfJ8bwMC/D9vqn6iwjoxBE1gkBNBc=";
 
   ldflags = [
     "-X"
