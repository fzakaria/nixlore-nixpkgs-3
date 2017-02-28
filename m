From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] glances service: Disable username/password
Date: Tue, 28 Feb 2017 10:56:57 +0000
Message-ID: <23266.patch.4bb5c7f35239@nixpkgs.nixlore.dev>
In-Reply-To: <23266@nixpkgs.nixlore.dev>
References: <23266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23266/commits/4bb5c7f3523920f97002ef9df654f9241f23d7fb
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two flags do not work as expected. I would expect to be able to
pass a parameter to them like so:

    glances --username user --password kittensAreCute

but they do not take any parameters. Therefor, disable them.
---
 nixos/modules/services/monitoring/glances.nix | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/monitoring/glances.nix b/nixos/modules/services/monitoring/glances.nix
index aa0f1de78a56..7638a95a7245 100644
--- a/nixos/modules/services/monitoring/glances.nix
+++ b/nixos/modules/services/monitoring/glances.nix
@@ -33,8 +33,8 @@ let
     + "--config ${mkConfig cfg}"
     + "${mkNamedFlag cfg "listenAddress" "bind"}"
     + "${mkFlag cfg "port"}"
-    + "${mkFlag cfg "username"}"
-    + "${mkFlag cfg "password"}"
+    # + "${mkFlag cfg "username"}"
+    # + "${mkFlag cfg "password"}"
     + "${mkFlag cfg "disable-alert"}"
     + "${mkFlag cfg "disable-amps"}"
     + "${mkFlag cfg "disable-cpu"}"
@@ -120,17 +120,19 @@ in
         description = "Port to listen on.";
       };
 
-      username = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = "Username";
-      };
+      # The "username" option does not work as I would expect it to
+      # username = mkOption {
+      #   type = types.nullOr types.str;
+      #   default = null;
+      #   description = "Username";
+      # };
 
-      password = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = "Password";
-      };
+      # The "password" option does not work as I would expect it to
+      # password = mkOption {
+      #   type = types.nullOr types.str;
+      #   default = null;
+      #   description = "Password";
+      # };
 
       conf = mkOption {
         type = types.str;
