From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/60] nixos/taskserver: Remove client.cert option
Date: Tue, 05 Apr 2016 17:20:25 +0000
Message-ID: <14476.patch.85832de2e829@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/85832de2e8291163b62386d705b5b394a06cfac8
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option is solely for debugging purposes (particularly the unit tests
of the project itself) and doesn't make sense to include it in the NixOS
module options.

If people want to use this, we might want to introduce another option so
that we can insert arbitrary configuration lines.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver/default.nix b/nixos/modules/services/misc/taskserver/default.nix
index 3a9669ddd266..62e35803117c 100644
--- a/nixos/modules/services/misc/taskserver/default.nix
+++ b/nixos/modules/services/misc/taskserver/default.nix
@@ -38,7 +38,6 @@ let
     ${mkConfLine "request.limit" cfg.requestLimit}
 
     # client
-    ${mkConfLine "client.cert" cfg.client.cert}
     ${mkConfLine "client.allow" cfg.allowedClientIDs}
     ${mkConfLine "client.deny" cfg.disallowedClientIDs}
 
@@ -226,15 +225,6 @@ in {
         '';
       };
 
-      client.cert = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = ''
-          Fully qualified path of the client cert. This is used by the
-          <command>client</command> command.
-        '';
-      };
-
       server = {
         host = mkOption {
           type = types.str;
