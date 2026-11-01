From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] mautrix-telegram: 26.09 -> 26.12
Date: Sun, 01 Nov 2026 14:10:07 +0000
Message-ID: <581772.patch.b3bffa9b5157@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/b3bffa9b51574b99d91c06515049d38272a09ca2
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md          |  5 +++--
 .../services/matrix/mautrix/telegram.md       | 21 ++++++++++++-------
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 10 ++++-----
 3 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index c0f3863b5e96..87602c98d8cd 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -58,9 +58,10 @@
   `sara init` now creates a starter configuration file.
   See the [upstream changelog](https://github.com/cledouarec/sara/blob/sara-cli-v0.13.0/sara-cli/CHANGELOG.md) for details.
 
-- `mautrix-telegram` 26.09 replaces the Python bridge (0.15.3) with the Go rewrite.
+- `mautrix-telegram` 26.12 replaces the Python bridge (0.15.3) with the Go rewrite (built with goolm by default).
   To keep an existing bridge, stop the Python bridge and back up its database, configuration, and appservice registration.
-  Run 26.09 against the existing database to migrate it. Check the migrated configuration and verify the bridge works.
+  Run an intermediate Go release ([26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), for example) against the existing database to migrate it. Check the migrated configuration and verify the bridge works before upgrading to 26.12.
+  Do not point 26.12 directly at the Python database: [upstream removed the migration in 26.10](https://github.com/mautrix/telegram/releases/tag/v0.2610.0).
   Migrating the bridge database does not delete messages from Telegram or from existing Matrix rooms. For a Telegram group that is not a supergroup, only one bridged user keeps the original portal room; other users get new rooms that do not inherit the original room history.
   Starting with an empty bridge database instead loses the links between existing Matrix rooms and Telegram chats.
   The old relaybot is not migrated. See the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0) for relay setup and changes to group portals and management rooms.
diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
index 3004926ed852..645b79238c15 100644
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
+6. Start the packaged bridge (26.12) with the migrated database.
 
 Existing Telegram and Matrix messages are not erased by migration. In a
 multi-user bridge, only one user keeps the original portal for a Telegram group
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index a4d132f7834f..560fecdcf543 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -8,8 +8,8 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "26.09";
-  tag = "v0.2609.0";
+  version = "26.12";
+  tag = "v0.2612.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "mautrix";
     repo = "telegram";
     inherit (finalAttrs) tag;
-    hash = "sha256-M8kQap14MRh3tlqOe7JxLkJlsNsJY/COztv0AqvdgF0=";
+    hash = "sha256-sFx20KfkkdqBo2zVXr0Mpv/7d/xTjUeAFcGHsdvdY9M=";
   };
 
-  vendorHash = "sha256-qW/v/QmhQRF2SAMUNXE2mfVGVEp+DU3gESWVRKHqfGM=";
+  vendorHash = "sha256-84NDhpbqWoMlXIZCUS/XXi5glP0odiiX+zJ8uBfXfxQ=";
 
   subPackages = [ "cmd/mautrix-telegram" ];
 
@@ -30,8 +30,6 @@ buildGoModule (finalAttrs: {
     "main.Tag=${finalAttrs.tag}"
   ];
 
-  tags = [ "goolm" ];
-
   doCheck = false;
 
   doInstallCheck = true;
