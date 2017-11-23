From: "Kosyrev Serge" <serge.kosyrev@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildkite-agent: secrecy improvements: non-store, non-Nix provisioning of secrets
Date: Thu, 23 Nov 2017 16:13:37 +0000
Message-ID: <31979.patch.0bb22ede15b5@nixpkgs.nixlore.dev>
In-Reply-To: <31979@nixpkgs.nixlore.dev>
References: <31979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31979/commits/0bb22ede15b528928edee746f60cfe843bb448e4
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildkite-agent.nix                       | 53 ++++++++++++-------
 1 file changed, 35 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 267bc16862c9..2395987d499b 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -3,16 +3,11 @@
 with lib;
 
 let
+  ## isPath :: String -> Bool
+  isPath = x: !(isAttrs x || isList x || isFunction x || isString x || isInt x || isBool x || isNull x)
+               || (isString x && builtins.substring 0 1 x == "/");
+
   cfg = config.services.buildkite-agent;
-  configFile = pkgs.writeText "buildkite-agent.cfg"
-    ''
-      token="${cfg.token}"
-      name="${cfg.name}"
-      meta-data="${cfg.meta-data}"
-      hooks-path="${pkgs.buildkite-agent}/share/hooks"
-      build-path="/var/lib/buildkite-agent/builds"
-      bootstrap-script="${pkgs.buildkite-agent}/share/bootstrap.sh"
-    '';
 in
 
 {
@@ -21,9 +16,11 @@ in
       enable = mkEnableOption "buildkite-agent";
 
       token = mkOption {
-        type = types.str;
+        type = types.either types.str types.path;
         description = ''
           The token from your Buildkite "Agents" page.
+
+          Either a literal string value, or a path to the token file.
         '';
       };
 
@@ -44,15 +41,19 @@ in
 
       openssh =
         { privateKey = mkOption {
-            type = types.str;
+            type = types.either types.str types.path;
             description = ''
               Private agent key.
+
+              Either a literal string value, or a path to the token file.
             '';
           };
           publicKey = mkOption {
-            type = types.str;
+            type = types.either types.str types.path;
             description = ''
               Public agent key.
+
+              Either a literal string value, or a path to the token file.
             '';
           };
         };
@@ -65,27 +66,43 @@ in
         home = "/var/lib/buildkite-agent";
         createHome = true;
         description = "Buildkite agent user";
+        extraGroups = [ "keys" ];
       };
 
     environment.systemPackages = [ pkgs.buildkite-agent ];
 
     systemd.services.buildkite-agent =
+      let copyOrEcho       = x: target: perms:
+                             (if isPath x
+                              then "cp -f ${x} ${target}; "
+                              else "echo '${x}' > ${target}; ")
+                             + "${pkgs.coreutils}/bin/chmod ${toString perms} ${target}; ";
+          catOrLiteral     = x:
+                             (if isPath x
+                              then "$(cat ${toString x})"
+                              else "${x}");
+      in
       { description = "Buildkite Agent";
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
         environment.HOME = "/var/lib/buildkite-agent";
         preStart = ''
             ${pkgs.coreutils}/bin/mkdir -m 0700 -p /var/lib/buildkite-agent/.ssh
+            ${copyOrEcho cfg.openssh.privateKey "/var/lib/buildkite-agent/.ssh/id_rsa"     600}
+            ${copyOrEcho cfg.openssh.publicKey  "/var/lib/buildkite-agent/.ssh/id_rsa.pub" 600}
 
-            echo "${cfg.openssh.privateKey}" > /var/lib/buildkite-agent/.ssh/id_rsa
-            ${pkgs.coreutils}/bin/chmod 600 /var/lib/buildkite-agent/.ssh/id_rsa
-
-            echo "${cfg.openssh.publicKey}" > /var/lib/buildkite-agent/.ssh/id_rsa.pub
-            ${pkgs.coreutils}/bin/chmod 600 /var/lib/buildkite-agent/.ssh/id_rsa.pub
+            cat > "/var/lib/buildkite-agent/buildkite-agent.cfg" <<EOF
+            token="${catOrLiteral cfg.token}"
+            name="${cfg.name}"
+            meta-data="${cfg.meta-data}"
+            hooks-path="${pkgs.buildkite-agent}/share/hooks"
+            build-path="/var/lib/buildkite-agent/builds"
+            bootstrap-script="${pkgs.buildkite-agent}/share/bootstrap.sh"
+            EOF
           '';
 
         serviceConfig =
-          { ExecStart = "${pkgs.buildkite-agent}/bin/buildkite-agent start --config ${configFile}";
+          { ExecStart = "${pkgs.buildkite-agent}/bin/buildkite-agent start --config /var/lib/buildkite-agent/buildkite-agent.cfg";
             User = "buildkite-agent";
             RestartSec = 5;
             Restart = "on-failure";
