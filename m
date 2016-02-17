From: "tg(x)" <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmilter: remove invalid debug option
Date: Wed, 17 Feb 2016 22:39:16 +0000
Message-ID: <13080.patch.bd5c72432536@nixpkgs.nixlore.dev>
In-Reply-To: <13080@nixpkgs.nixlore.dev>
References: <13080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13080/commits/bd5c7243253658ace0cc90f7fca4a249df016792
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/rmilter.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/mail/rmilter.nix b/nixos/modules/services/mail/rmilter.nix
index a6e2a9fc7808..72a49fa9c109 100644
--- a/nixos/modules/services/mail/rmilter.nix
+++ b/nixos/modules/services/mail/rmilter.nix
@@ -47,11 +47,6 @@ in
         description = "Whether to run the rmilter daemon.";
       };
 
-      debug = mkOption {
-        default = false;
-        description = "Whether to run the rmilter daemon in debug mode.";
-      };
-
       user = mkOption {
         type = types.string;
         default = "rmilter";
@@ -168,7 +163,7 @@ milter_default_action = accept
       after = [ "network.target" ];
 
       serviceConfig = {
-        ExecStart = "${pkgs.rmilter}/bin/rmilter ${optionalString cfg.debug "-d"} -n -c ${rmilterConfigFile}";
+        ExecStart = "${pkgs.rmilter}/bin/rmilter -n -c ${rmilterConfigFile}";
         User = cfg.user;
         Group = cfg.group;
         PermissionsStartOnly = true;
