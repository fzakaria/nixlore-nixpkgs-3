From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] nixos/redis: don't change permissions of redis.conf
Date: Sun, 11 Jan 2026 05:18:28 +0000
Message-ID: <478929.patch.42e8a76815f9@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/42e8a76815f9e0befa22bd994a2587bcbe2fd911
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Permission change requires sed to write to a temporary file
and then move due to the SystemCallFilter.
Also use `LoadCredential` for passing the secret paths.
---
 nixos/modules/services/databases/redis.nix | 116 +++++++++++----------
 1 file changed, 60 insertions(+), 56 deletions(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 79f5a8324bb2..2632fc4b1266 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -594,6 +594,12 @@ in
           ExecStart = "${cfg.package}/bin/${
             cfg.package.serverBin or "redis-server"
           } /var/lib/${redisName name}/redis.conf ${lib.escapeShellArgs conf.extraParams}";
+          LoadCredential =
+            lib.optional (conf.requirePassFile != null) "require-pass:${conf.requirePassFile}"
+            ++ lib.optional (conf.masterAuthFile != null) "master-auth:${conf.masterAuthFile}"
+            ++ lib.optional (
+              conf.sentinelAuthPassFile != null
+            ) "sentinel-auth-pass:${conf.sentinelAuthPassFile}";
 
           # NOTE: Redis/Valkey Sentinel persists dynamic cluster state by rewriting its
           # configuration file at runtime (redis.conf). This includes monitors,
@@ -605,63 +611,61 @@ in
           # overwriting state that is owned and maintained by Sentinel itself.
           # This is an intentional deviation from strict declarative semantics and
           # is required for correct Sentinel operation.
-          ExecStartPre =
-            "+"
-            + pkgs.writeShellScript "${redisName name}-prep-conf" (
-              let
-                redisConfVar = "/var/lib/${redisName name}/redis.conf";
-                redisConfRun = "/run/${redisName name}/nixos.conf";
-                redisConfStore = redisConfig conf.settings;
-              in
-              ''
-                touch "${redisConfVar}" "${redisConfRun}"
-                chown '${conf.user}':'${conf.group}' "${redisConfVar}" "${redisConfRun}"
-                chmod 0600 "${redisConfVar}" "${redisConfRun}"
-                if [ ! -s ${redisConfVar} ]; then
-                  echo 'include "${redisConfRun}"' > "${redisConfVar}"
+          ExecStartPre = pkgs.writeShellScript "${redisName name}-prep-conf" (
+            let
+              redisConfVar = "/var/lib/${redisName name}/redis.conf";
+              redisConfRun = "/run/${redisName name}/nixos.conf";
+              redisConfStore = redisConfig conf.settings;
+            in
+            ''
+              if [ ! -s ${redisConfVar} ]; then
+                echo 'include "${redisConfRun}"' > "${redisConfVar}"
+              fi
+              echo 'include "${redisConfStore}"' > "${redisConfRun}"
+              ${lib.optionalString (conf.requirePassFile != null) ''
+                echo "requirepass @REQUIRE_PASS@" >> "${redisConfRun}"
+                ${lib.getExe pkgs.replace-secret} '@REQUIRE_PASS@' "$CREDENTIALS_DIRECTORY"/require-pass "${redisConfRun}"
+              ''}
+              ${lib.optionalString (conf.masterUser != null) ''
+                echo "masteruser ${conf.masterUser}" >> "${redisConfRun}"
+              ''}
+              ${lib.optionalString (conf.masterAuthFile != null) ''
+                echo "masterauth @MASTER_AUTH@" >> "${redisConfRun}"
+                ${lib.getExe pkgs.replace-secret} '@MASTER_AUTH@' "$CREDENTIALS_DIRECTORY"/master-auth "${redisConfRun}"
+              ''}
+              ${lib.optionalString (conf.sentinelMasterHost != null) ''
+                sentinel_monitor_line="sentinel monitor ${conf.sentinelMasterName} ${conf.sentinelMasterHost} ${toString conf.sentinelMasterPort} ${toString conf.sentinelMasterQuorum}"
+                if grep -qE "^sentinel monitor ${conf.sentinelMasterName}\b" "${redisConfVar}"; then
+                  sed \
+                    "s|^sentinel monitor ${conf.sentinelMasterName}\b.*|$sentinel_monitor_line|" "${redisConfVar}" > "${redisConfVar}".tmp
+                  mv "${redisConfVar}".tmp "${redisConfVar}"
+                else
+                  echo "$sentinel_monitor_line" >> "${redisConfVar}"
                 fi
-                echo 'include "${redisConfStore}"' > "${redisConfRun}"
-                ${lib.optionalString (conf.requirePassFile != null) ''
-                  echo "requirepass @REQUIRE_PASS@" >> "${redisConfRun}"
-                  ${lib.getExe pkgs.replace-secret} '@REQUIRE_PASS@' ${lib.escapeShellArg conf.requirePassFile} "${redisConfRun}"
-                ''}
-                ${lib.optionalString (conf.masterUser != null) ''
-                  echo "masteruser ${conf.masterUser}" >> "${redisConfRun}"
-                ''}
-                ${lib.optionalString (conf.masterAuthFile != null) ''
-                  echo "masterauth @MASTER_AUTH@" >> "${redisConfRun}"
-                  ${lib.getExe pkgs.replace-secret} '@MASTER_AUTH@' ${lib.escapeShellArg conf.masterAuthFile} "${redisConfRun}"
-                ''}
-                ${lib.optionalString (conf.sentinelMasterHost != null) ''
-                  sentinel_monitor_line="sentinel monitor ${conf.sentinelMasterName} ${conf.sentinelMasterHost} ${toString conf.sentinelMasterPort} ${toString conf.sentinelMasterQuorum}"
-                  if grep -qE "^sentinel monitor ${conf.sentinelMasterName}\b" "${redisConfVar}"; then
-                    sed -i \
-                      "s|^sentinel monitor ${conf.sentinelMasterName}\b.*|$sentinel_monitor_line|" "${redisConfVar}"
-                  else
-                    echo "$sentinel_monitor_line" >> "${redisConfVar}"
-                  fi
-                ''}
-                ${lib.optionalString (conf.sentinelAuthUser != null) ''
-                  sentinel_auth_user_line="sentinel auth-user ${conf.sentinelMasterName} ${conf.sentinelAuthUser}"
-                  if grep -qE "^sentinel auth-user ${conf.sentinelMasterName}\b" "${redisConfVar}"; then
-                    sed -i \
-                      "s|^sentinel auth-user ${conf.sentinelMasterName}\b.*|$sentinel_auth_user_line|" "${redisConfVar}"
-                  else
-                    echo "$sentinel_auth_user_line" >> "${redisConfVar}"
-                  fi
-                ''}
-                ${lib.optionalString (conf.sentinelAuthPassFile != null) ''
-                  sentinel_auth_pass_line="sentinel auth-pass ${conf.sentinelMasterName} @SENTINEL_AUTH_PASS@"
-                  if grep -qE "^sentinel auth-pass ${conf.sentinelMasterName}\b" "${redisConfVar}"; then
-                    sed -i \
-                      "s|^sentinel auth-pass ${conf.sentinelMasterName}\b.*|$sentinel_auth_pass_line|" "${redisConfVar}"
-                  else
-                    echo "$sentinel_auth_pass_line" >> "${redisConfVar}"
-                  fi
-                  ${lib.getExe pkgs.replace-secret} '@SENTINEL_AUTH_PASS@' ${lib.escapeShellArg conf.sentinelAuthPassFile} "${redisConfVar}"
-                ''}
-              ''
-            );
+              ''}
+              ${lib.optionalString (conf.sentinelAuthUser != null) ''
+                sentinel_auth_user_line="sentinel auth-user ${conf.sentinelMasterName} ${conf.sentinelAuthUser}"
+                if grep -qE "^sentinel auth-user ${conf.sentinelMasterName}\b" "${redisConfVar}"; then
+                  sed \
+                    "s|^sentinel auth-user ${conf.sentinelMasterName}\b.*|$sentinel_auth_user_line|" "${redisConfVar}" > "${redisConfVar}".tmp
+                  mv "${redisConfVar}".tmp "${redisConfVar}"
+                else
+                  echo "$sentinel_auth_user_line" >> "${redisConfVar}"
+                fi
+              ''}
+              ${lib.optionalString (conf.sentinelAuthPassFile != null) ''
+                sentinel_auth_pass_line="sentinel auth-pass ${conf.sentinelMasterName} @SENTINEL_AUTH_PASS@"
+                if grep -qE "^sentinel auth-pass ${conf.sentinelMasterName}\b" "${redisConfVar}"; then
+                  sed \
+                    "s|^sentinel auth-pass ${conf.sentinelMasterName}\b.*|$sentinel_auth_pass_line|" "${redisConfVar}" > "${redisConfVar}".tmp
+                  mv "${redisConfVar}".tmp "${redisConfVar}"
+                else
+                  echo "$sentinel_auth_pass_line" >> "${redisConfVar}"
+                fi
+                ${lib.getExe pkgs.replace-secret} '@SENTINEL_AUTH_PASS@' "$CREDENTIALS_DIRECTORY"/sentinel-auth-pass "${redisConfVar}"
+              ''}
+            ''
+          );
           Type = "notify";
           # User and group
           User = conf.user;
