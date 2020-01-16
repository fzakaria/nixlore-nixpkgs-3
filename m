From: "Mark Karpov" <markkarpov92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Re-organize the buildkite agent module
Date: Thu, 16 Jan 2020 15:23:44 +0000
Message-ID: <77831.patch.b70ea63415b5@nixpkgs.nixlore.dev>
In-Reply-To: <77831@nixpkgs.nixlore.dev>
References: <77831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77831/commits/b70ea63415b5eab7be772ae106ca69d00a530998
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are four changes:

* Made `openssh.privateKeyPath` and `openssh.publicKeyPath` optional.
* Made the `meta-deta` confinguration option accept a string dictionary
  instead of a plain string.
* In the version 3.x of buildkite agent `meta-data` is called `tags`. To
  keep support for both 2.x and 3.x versions of the agent, I just added the
  configuration option called `tags` which mirrors `meta-data`.
* In the previous commit it should have been `cfg.package` instead of
  `cfg.buildkite-agent`. This commit fixes that.
---
 .../buildkite-agent.nix                       | 64 +++++++++++++++----
 1 file changed, 50 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index e996680bedaf..10fcb0be86fe 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -75,12 +75,30 @@ in
       };
 
       meta-data = mkOption {
-        type = types.str;
-        default = "";
-        example = "queue=default,docker=true,ruby2=true";
+        type = types.attrsOf types.str;
+        default = {};
+        example = {
+          queue = "default";
+          docker = "true";
+          ruby2 = "true";
+        };
         description = ''
-          Meta data for the agent. This is a comma-separated list of
-          <code>key=value</code> pairs.
+          Meta data for the agent. If you are using version 3 of buildkite
+          agent, use "tags" instead.
+        '';
+      };
+
+      tags = mkOption {
+        type = types.attrsOf types.str;
+        default = {};
+        example = {
+          queue = "default";
+          docker = "true";
+          ruby2 = "true";
+        };
+        description = ''
+          Meta data for the agent. If you are using version 2 of buildkite
+          agent, use "meta-data" instead.
         '';
       };
 
@@ -95,7 +113,8 @@ in
 
       openssh =
         { privateKeyPath = mkOption {
-            type = types.path;
+            type = types.nullOr types.path;
+            default = null;
             description = ''
               Private agent key.
 
@@ -104,7 +123,8 @@ in
             '';
           };
           publicKeyPath = mkOption {
-            type = types.path;
+            type = types.nullOr types.path;
+            default = null;
             description = ''
               Public agent key.
 
@@ -210,20 +230,36 @@ in
         ##     don't end up in the Nix store.
         preStart = let
           sshDir = "${cfg.dataDir}/.ssh";
-          metaData = if cfg.meta-data == ""
+          renderTags = xs:
+            concatStringsSep "," (mapAttrsToList (k: v: "${k}=${v}") xs);
+          metaData = if cfg.meta-data == {}
+            then ""
+            else "meta-data=\"${renderTags cfg.meta-data}\"";
+          tags = if cfg.tags == {}
             then ""
-            else "meta-data=${cfg.meta-data}";
+            else "tags=\"${renderTags cfg.tags}\"";
+          copyPrivateKey = if cfg.openssh.privateKeyPath == null
+            then ""
+            else ''
+            cp -f "${toString cfg.openssh.privateKeyPath}" "${sshDir}/id_rsa"
+            chmod 600 "{sshDir}"/id_rsa
+            '';
+          copyPublicKey = if cfg.openssh.publicKeyPath == null
+            then ""
+            else ''
+            cp -f "${toString cfg.openssh.publicKeyPath}"  "${sshDir}/id_rsa.pub"
+            chmod 600 "{sshDir}"/id_rsa.pub
+            '';
         in
           ''
             mkdir -m 0700 -p "${sshDir}"
-            cp -f "${toString cfg.openssh.privateKeyPath}" "${sshDir}/id_rsa"
-            cp -f "${toString cfg.openssh.publicKeyPath}"  "${sshDir}/id_rsa.pub"
-            chmod 600 "${sshDir}"/id_rsa*
-
+            ${copyPrivateKey}
+            ${copyPublicKey}
             cat > "${cfg.dataDir}/buildkite-agent.cfg" <<EOF
             token="$(cat ${toString cfg.tokenPath})"
             name="${cfg.name}"
             ${metaData}
+            ${tags}
             build-path="${cfg.dataDir}/builds"
             hooks-path="${cfg.hooksPath}"
             ${cfg.extraConfig}
@@ -231,7 +267,7 @@ in
           '';
 
         serviceConfig =
-          { ExecStart = "${cfg.buildkite-agent}/bin/buildkite-agent start --config /var/lib/buildkite-agent/buildkite-agent.cfg";
+          { ExecStart = "${cfg.package}/bin/buildkite-agent start --config /var/lib/buildkite-agent/buildkite-agent.cfg";
             User = "buildkite-agent";
             RestartSec = 5;
             Restart = "on-failure";
