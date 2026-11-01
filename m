From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/mautrix: test telegram, signal and whatsapp bridges
Date: Sun, 01 Nov 2026 14:10:10 +0000
Message-ID: <581772.patch.8bd85410320b@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/8bd85410320bdcef684b45631f298676ef6c0a1f
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 nixos/tests/all-tests.nix                    |   3 +
 nixos/tests/matrix/mautrix.nix               | 191 +++++++++++++++++++
 pkgs/by-name/ma/mautrix-signal/package.nix   |   2 +
 pkgs/by-name/ma/mautrix-telegram/package.nix |   2 +
 pkgs/by-name/ma/mautrix-whatsapp/package.nix |  10 +-
 5 files changed, 205 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/matrix/mautrix.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..35b7620f9414 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1130,6 +1130,9 @@ in
   mautrix-discord = runTest ./matrix/mautrix-discord.nix;
   mautrix-meta-postgres = runTest ./matrix/mautrix-meta-postgres.nix;
   mautrix-meta-sqlite = runTest ./matrix/mautrix-meta-sqlite.nix;
+  mautrix-signal = runTest (import ./matrix/mautrix.nix { bridgeType = "signal"; });
+  mautrix-telegram = runTest (import ./matrix/mautrix.nix { bridgeType = "telegram"; });
+  mautrix-whatsapp = runTest (import ./matrix/mautrix.nix { bridgeType = "whatsapp"; });
   mealie = runTest ./mealie.nix;
   mediamtx = runTest ./mediamtx.nix;
   mediatomb = runTest ./mediatomb.nix;
diff --git a/nixos/tests/matrix/mautrix.nix b/nixos/tests/matrix/mautrix.nix
new file mode 100644
index 000000000000..bfab60ef2b42
--- /dev/null
+++ b/nixos/tests/matrix/mautrix.nix
@@ -0,0 +1,191 @@
+# The external networks require real accounts. Exercise the Matrix side of each
+# bridge without logging in to Telegram, Signal, or WhatsApp.
+{ bridgeType }:
+{ lib, pkgs, ... }:
+let
+  unit = "mautrix-${bridgeType}";
+  dataDir = "/var/lib/${unit}";
+  encryption = {
+    allow = false;
+    default = false;
+    require = false;
+  };
+in
+{
+  name = unit;
+  meta.maintainers = pkgs.${unit}.meta.maintainers;
+
+  nodes.machine = {
+    services.matrix-synapse = {
+      enable = true;
+      settings = {
+        server_name = "homeserver";
+        database.name = "sqlite3";
+        enable_registration = true;
+        # Test-only: no registration verification is needed in the isolated VM.
+        enable_registration_without_verification = true;
+        listeners = [
+          {
+            bind_addresses = [
+              "127.0.0.1"
+              "::1"
+            ];
+            port = 8008;
+            type = "http";
+            tls = false;
+            resources = [ { names = [ "client" ]; } ];
+          }
+        ];
+      };
+    };
+
+    services.${unit} = {
+      enable = true;
+      environmentFiles = [
+        (pkgs.writeText "mautrix-test-first.env" ''
+          BOT_DISPLAYNAME="First bridge bot"
+        '')
+        (pkgs.writeText "mautrix-test-secrets.env" ''
+          BOT_DISPLAYNAME="Test bridge bot"
+          MAUTRIX_BRIDGE_LOGIN_SHARED_SECRET=as_token:fallback
+          MAUTRIX_${lib.toUpper bridgeType}_BRIDGE_LOGIN_SHARED_SECRET=as_token:double-puppet-test-secret
+          TELEGRAM_API_ID=123456
+          TELEGRAM_API_HASH=0123456789abcdef0123456789abcdef
+          TGCFG_APPSERVICE__PORT=29317
+        '')
+      ];
+      settings = {
+        inherit encryption;
+        env_config_prefix = lib.mkIf (bridgeType == "telegram") "TGCFG_";
+        # A successful ping to 29317 requires the upstream env override.
+        appservice.port = lib.mkIf (bridgeType == "telegram") 29316;
+        appservice.address = lib.mkIf (bridgeType == "telegram") "http://127.0.0.1:29317";
+        network = lib.optionalAttrs (bridgeType == "telegram") {
+          api_id = "json::$TELEGRAM_API_ID";
+          api_hash = "$TELEGRAM_API_HASH";
+        };
+        appservice.bot.displayname = "$BOT_DISPLAYNAME";
+        bridge = {
+          command_prefix = "!test";
+          permissions."@alice:homeserver" = "user";
+        };
+      };
+    };
+
+    systemd.tmpfiles.rules = lib.optionals (bridgeType == "signal") [
+      "d ${dataDir} 0750 ${unit} ${unit} -"
+      ''f ${dataDir}/signal-registration.yaml 0600 ${unit} ${unit} - {"as_token":"legacy-as-token","hs_token":"legacy-hs-token","sender_localpart":"legacy_sender"}''
+    ];
+
+    environment.systemPackages = [
+      pkgs.curl
+      pkgs.jq
+      pkgs.yq
+    ];
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      appservicePort =
+        if bridgeType == "telegram" then
+          "29317"
+        else
+          toString nodes.machine.services.${unit}.settings.appservice.port;
+      registrationFile = nodes.machine.services.${unit}.registrationFile;
+    in
+    ''
+      import json
+      import shlex
+      from urllib.parse import quote
+
+      def api_command(method, path, data=None, token=None):
+          args = ["curl", "--fail", "--silent", "--show-error", "-X", method]
+          if token:
+              args += ["-H", f"Authorization: Bearer {token}"]
+          if data is not None:
+              args += ["-H", "Content-Type: application/json", "--data", json.dumps(data)]
+          args += ["http://127.0.0.1:8008/_matrix/client/" + path]
+          return shlex.join(args)
+
+      def api(method, path, data=None, token=None):
+          return json.loads(machine.succeed(api_command(method, path, data, token)))
+
+      def config_value(expression):
+          return machine.succeed(f"yq -r {shlex.quote(expression)} ${dataDir}/config.yaml").strip()
+
+      def ping_bridge():
+          machine.wait_until_succeeds(api_command(
+              "POST", "v1/appservice/${bridgeType}/ping?user_id=" + quote(bot_id, safe=""),
+              {}, as_token,
+          ))
+
+      start_all()
+      bot_id = "@${bridgeType}bot:homeserver"
+
+      with subtest("cold boot registers the bridge before Synapse starts"):
+          machine.wait_for_unit("matrix-synapse.service")
+          machine.wait_for_unit("${unit}-registration.service")
+          machine.wait_for_unit("${unit}.service")
+          machine.wait_for_open_port(${appservicePort})
+          as_token = config_value(".appservice.as_token")
+          hs_token = config_value(".appservice.hs_token")
+          assert as_token and hs_token
+          ping_bridge()
+
+      with subtest("tokens, environment files, and registration permissions"):
+          registration = json.loads(machine.succeed("yq . ${registrationFile}"))
+          assert registration["as_token"] == as_token
+          assert registration["hs_token"] == hs_token
+          if "${bridgeType}" == "signal":
+              assert (as_token, hs_token) == ("legacy-as-token", "legacy-hs-token")
+              assert registration["sender_localpart"] == "legacy_sender"
+          assert registration["rate_limited"] is False
+          assert config_value(".homeserver.domain") == "homeserver"
+          assert config_value(".homeserver.address") == "http://127.0.0.1:8008"
+          assert config_value(".appservice.bot.displayname") == "Test bridge bot"
+          assert config_value(".double_puppet.secrets[\"homeserver\"]") == "as_token:double-puppet-test-secret"
+          assert machine.succeed("stat -c %a ${dataDir}/config.yaml").strip() == "600"
+          assert machine.succeed("stat -c %a ${registrationFile}").strip() == "640"
+          machine.succeed("su matrix-synapse -s /bin/sh -c 'test -r ${registrationFile}'")
+          machine.fail("su matrix-synapse -s /bin/sh -c 'test -r ${dataDir}/config.yaml'")
+          machine.fail("su matrix-synapse -s /bin/sh -c 'test -r ${dirOf registrationFile}/config.yaml'")
+          machine.fail("su ${unit} -s /bin/sh -c 'test -w ${registrationFile}'")
+          machine.fail("su ${unit} -s /bin/sh -c 'test -w ${dirOf registrationFile}'")
+          # Old installations can have a group-readable database. Check access
+          # to the actual SQLite file without relying on migration to chmod it.
+          machine.succeed("chmod 0640 ${dataDir}/${unit}.db")
+          machine.fail("su matrix-synapse -s /bin/sh -c 'test -r ${dataDir}/${unit}.db'")
+
+      with subtest("the bridge bot answers Matrix messages without an external account"):
+          token = api("POST", "v3/register", {
+              "username": "alice", "password": "test-password",
+              "auth": {"type": "m.login.dummy"},
+          })["access_token"]
+          room = api("POST", "v3/createRoom", {
+              "is_direct": True, "invite": [bot_id],
+              "preset": "trusted_private_chat",
+          }, token)["room_id"]
+          room_path = "v3/rooms/" + quote(room, safe="")
+          api("PUT", room_path + "/send/m.room.message/help", {
+              "msgtype": "m.text", "body": "!test help",
+          }, token)
+          messages = api_command("GET", room_path + "/messages?dir=b&limit=20", token=token)
+          machine.wait_until_succeeds(
+              messages + " | jq -e " + shlex.quote(
+                  'any(.chunk[]; .sender == "' + bot_id + '" and .type == "m.room.message")'
+              )
+          )
+
+      with subtest("regenerating registration and restarting preserves tokens"):
+          machine.succeed("systemctl restart ${unit}-registration.service")
+          machine.succeed("systemctl restart ${unit}.service")
+          machine.wait_for_unit("${unit}.service")
+          assert config_value(".appservice.as_token") == as_token
+          assert config_value(".appservice.hs_token") == hs_token
+          registration = json.loads(machine.succeed("yq . ${registrationFile}"))
+          assert registration["as_token"] == as_token
+          assert registration["hs_token"] == hs_token
+          ping_bridge()
+    '';
+}
diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index c7620fa88159..6b60a9a12536 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -7,6 +7,7 @@
   libsignal-ffi,
   zlib,
   versionCheckHook,
+  nixosTests,
   # This option enables the use of an experimental pure-Go implementation of
   # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
   # is not recommended by the mautrix developers, but they are interested in
@@ -68,6 +69,7 @@ buildGoModule (finalAttrs: {
   '';
 
   doInstallCheck = true;
+  passthru.tests.mautrix-signal = nixosTests.mautrix-signal;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index f82639f289e4..ac2aa3765153 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -5,6 +5,7 @@
   buildGoModule,
   fetchFromGitHub,
   olm,
+  nixosTests,
   withGoolm ? false,
 }:
 
@@ -36,6 +37,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests.mautrix-telegram = nixosTests.mautrix-telegram;
   };
 
   tags = lib.optional withGoolm "goolm";
diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index 0e8df165bfc7..0122e407f31b 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   nix-update-script,
+  nixosTests,
   buildGoModule,
   fetchFromGitHub,
   testers,
@@ -40,9 +41,12 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = mautrix-whatsapp;
-      version = "v${finalAttrs.version}";
+    tests = {
+      version = testers.testVersion {
+        package = mautrix-whatsapp;
+        version = "v${finalAttrs.version}";
+      };
+      mautrix-whatsapp = nixosTests.mautrix-whatsapp;
     };
   };
 
