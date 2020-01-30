From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] nixos/mastodon: add mastodon-env shell script to support tootctl
Date: Thu, 30 Jan 2020 05:17:22 +0000
Message-ID: <78810.patch.f17674ce226f@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/f17674ce226fedd46547c345ca2e06ad7822c539
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 45 +++++++++++++++++---
 nixos/tests/mastodon/webserver.nix           |  5 +++
 2 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 50271bb554a0..8bed1b5ea45d 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -28,6 +28,25 @@ let
     ES_PORT = toString(cfg.elasticsearch.port);
   } // cfg.extraConfig;
 
+  envFile = pkgs.writeText "mastodon.env" (lib.concatMapStrings (s: s + "\n") (
+    (lib.concatLists (lib.mapAttrsToList (name: value:
+     if value != null then [
+       "${name}=\"${toString value}\""
+      ] else []
+    ) env))));
+
+  mastodonEnv = pkgs.runCommand "mastodon-env" { preferLocalBuild = true; } ''
+    mkdir -p $out/bin
+    cat > $out/bin/mastodon-env << EOF
+    #!${pkgs.bash}/bin/bash
+    set -a
+    source "${envFile}"
+    source /var/lib/mastodon/.secrets_env
+    eval -- "\$@"
+    EOF
+    chmod +x $out/bin/mastodon-env
+  '';
+
 in {
 
   options = {
@@ -56,8 +75,17 @@ in {
 
       user = lib.mkOption {
         description = ''
-          User under which mastodon runs
-          If it is set to "mastodon", a user will be created.
+          User under which mastodon runs. If it is set to "mastodon",
+          that user will be created, otherwise it should be set to the
+          name of a user created elsewhere.  In both cases,
+          <package>mastodon</package> and a package containing only
+          the shell script <code>mastodon-env</code> will be added to
+          the user's package set. To run a command from
+          <package>mastodon</package> such as <code>tootctl</code>
+          with the environment configured by this module use
+          <code>mastodon-env</code>, as in:
+
+          <code>mastodon-env tootctl accounts create newuser --email newuser@example.com</code>
         '';
         type = lib.types.str;
         default = "mastodon";
@@ -464,10 +492,15 @@ in {
       ensureDatabases = [ cfg.database.name ];
     };
 
-    users.users.mastodon = lib.mkIf (cfg.user == "mastodon") {
-      isSystemUser = true;
-      inherit (cfg) group;
-    };
+    users.users = lib.mkMerge [
+      (lib.mkIf (cfg.user == "mastodon") {
+        mastodon = {
+          isSystemUser = true;
+          inherit (cfg) group;
+        };
+      })
+      (lib.attrsets.setAttrByPath [ cfg.user "packages" ] [ pkgs.mastodon mastodonEnv ])
+    ];
 
     users.groups.mastodon = lib.mkIf (cfg.group == "mastodon") { };
   };
diff --git a/nixos/tests/mastodon/webserver.nix b/nixos/tests/mastodon/webserver.nix
index 1f9888fd57cf..5e8cc57e9592 100644
--- a/nixos/tests/mastodon/webserver.nix
+++ b/nixos/tests/mastodon/webserver.nix
@@ -30,8 +30,13 @@ in {
 
   testScript =
     ''
+      def mastodon_cmd(cmd):
+          return f'su - mastodon -s /bin/sh -c "mastodon-env {cmd}" | cat'
+
+
       start_all()
       alice.wait_for_unit("multi-user.target")
+      alice.log(alice.succeed(mastodon_cmd("tootctl settings registrations open")))
       alice.wait_for_open_port(55001)
       alice.succeed("curl http://localhost:55001/")
     '';
