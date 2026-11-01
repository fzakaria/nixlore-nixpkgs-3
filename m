From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] mautrix-telegram_26_09: init at 26.09
Date: Sun, 01 Nov 2026 14:10:08 +0000
Message-ID: <581772.patch.d7a143dd3b35@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/d7a143dd3b354b2946051d86ac1375fa3902e78f
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the last Go release capable of migrating Python mautrix-telegram databases alongside the latest release, built with goolm to avoid the insecure libolm dependency.
---
 doc/release-notes/rl-2705.section.md          |  2 +-
 .../services/matrix/mautrix/telegram.md       | 12 ++--
 .../ma/mautrix-telegram_26_09/package.nix     | 55 +++++++++++++++++++
 3 files changed, 63 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ma/mautrix-telegram_26_09/package.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 87602c98d8cd..b505ad97a090 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -60,7 +60,7 @@
 
 - `mautrix-telegram` 26.12 replaces the Python bridge (0.15.3) with the Go rewrite (built with goolm by default).
   To keep an existing bridge, stop the Python bridge and back up its database, configuration, and appservice registration.
-  Run an intermediate Go release ([26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), for example) against the existing database to migrate it. Check the migrated configuration and verify the bridge works before upgrading to 26.12.
+  Run `mautrix-telegram_26_09` ([26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), packaged in Nixpkgs specifically for database migration) against the existing database to migrate it. Check the migrated configuration and verify the bridge works before upgrading to 26.12.
   Do not point 26.12 directly at the Python database: [upstream removed the migration in 26.10](https://github.com/mautrix/telegram/releases/tag/v0.2610.0).
   Migrating the bridge database does not delete messages from Telegram or from existing Matrix rooms. For a Telegram group that is not a supergroup, only one bridged user keeps the original portal room; other users get new rooms that do not inherit the original room history.
   Starting with an empty bridge database instead loses the links between existing Matrix rooms and Telegram chats.
diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
index 645b79238c15..06d470cb1ae9 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.md
+++ b/nixos/modules/services/matrix/mautrix/telegram.md
@@ -24,20 +24,22 @@ and `settings.homeserver.domain` if the defaults do not match your homeserver.
 
 ## Migrate from the Python bridge {#module-services-mautrix-telegram-migrate}
 
-Go releases starting with 26.10 cannot migrate the Python database.
+Go releases starting with 26.10 cannot migrate the Python database. Nixpkgs
+provides `pkgs.mautrix-telegram_26_09` specifically for this migration step.
 
 1. Stop the Python bridge and back up its database, configuration, and
    appservice registration.
-2. Run an intermediate Go release, such as
-   [26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), against
+2. Temporarily set `services.mautrix-telegram.package = pkgs.mautrix-telegram_26_09;`
+   (or run `mautrix-telegram` from `pkgs.mautrix-telegram_26_09` directly) against
    the existing database to migrate it.
-3. Verify that the intermediate release works with the migrated database.
+3. Verify that the intermediate 26.09 release works with the migrated database.
 4. Port the migrated settings to NixOS. Use `settings.network` for MTProto
    credentials and `settings.database` for the database connection. Preserve
    the original encryption pickle key if encryption was enabled.
 5. Archive the old `config.json` securely. The Go module uses `config.yaml`;
    archiving the old configuration does not migrate the database.
-6. Start the packaged bridge (26.12) with the migrated database.
+6. Remove the `package` override to start the default packaged bridge (26.12)
+   with the migrated database.
 
 Existing Telegram and Matrix messages are not erased by migration. In a
 multi-user bridge, only one user keeps the original portal for a Telegram group
diff --git a/pkgs/by-name/ma/mautrix-telegram_26_09/package.nix b/pkgs/by-name/ma/mautrix-telegram_26_09/package.nix
new file mode 100644
index 000000000000..61bf1a472762
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-telegram_26_09/package.nix
@@ -0,0 +1,55 @@
+# Pinned intermediate Go release kept solely for migrating databases from the
+# legacy Python mautrix-telegram bridge (0.15.3). Upstream removed the Python
+# database migration in 26.10.
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mautrix-telegram";
+  version = "26.09";
+  tag = "v0.2609.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "telegram";
+    inherit (finalAttrs) tag;
+    hash = "sha256-M8kQap14MRh3tlqOe7JxLkJlsNsJY/COztv0AqvdgF0=";
+  };
+
+  vendorHash = "sha256-qW/v/QmhQRF2SAMUNXE2mfVGVEp+DU3gESWVRKHqfGM=";
+
+  subPackages = [ "cmd/mautrix-telegram" ];
+
+  ldflags = [
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
+  ];
+
+  # Avoid the insecure libolm dependency; goolm became the default in later releases.
+  tags = [ "goolm" ];
+
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/mautrix/telegram";
+    description = "Matrix-Telegram hybrid puppeting/relaybot bridge (26.09, for migrating from the Python bridge)";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      bartoostveen
+      nyanloutre
+      nickcao
+    ];
+    mainProgram = "mautrix-telegram";
+  };
+})
