From: "Pacman99" <pachum99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/loolwsd: add option for setting loolwsd trusted host
Date: Thu, 09 Jan 2020 18:02:13 +0000
Message-ID: <77383.patch.35d4f14fdb6d@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383/commits/35d4f14fdb6dfcb30add3c90bf727c5d5985734e
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/loolwsd/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/web-apps/loolwsd/default.nix b/nixos/modules/services/web-apps/loolwsd/default.nix
index 3647812eb51b..ad2ca2e64f27 100644
--- a/nixos/modules/services/web-apps/loolwsd/default.nix
+++ b/nixos/modules/services/web-apps/loolwsd/default.nix
@@ -22,6 +22,7 @@ let
     # should be able to avoid mismatches of package name with the corresponding locale name
     "allowed_languages" = concatMapStringsSep " " (builtins.substring 0 2) cfg.dictionaries;
   } // (optionalAttrs cfg.proxy.enable { server_name = cfg.proxy.hostname; })
+  // (optionalAttrs (cfg.trustedHost != "") { "storage.wopi.host[0]" = cfg.trustedHost; })
   // cfg.settings;
   cmdLineVal = v: if v == true then "true" else if v == false then "false" else escapeShellArg v;
 
@@ -72,6 +73,16 @@ in
       '';
     };
 
+    trustedHost = mkOption {
+      type = str;
+      default = config.services.nextcloud.hostName or "";
+      defaultText = "\${config.services.nextcloud.hostName}";
+      example = "cloud.example.com";
+      description = ''
+        Regex expression matching hostnames that are trusted to use loolwsd
+      '';
+    };
+
     proxy = {
       enable = mkEnableOption "nginx proxy for loolwsd daemon";
 
