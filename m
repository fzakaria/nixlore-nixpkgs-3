From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/pdns-recursor: add type description to the `settings` option
Date: Sun, 24 May 2020 22:36:29 +0000
Message-ID: <88828.patch.3d5ad5df919c@nixpkgs.nixlore.dev>
In-Reply-To: <88828@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828/commits/3d5ad5df919c328ac1b308aa94b601b34ed3a511
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/pdns-recursor.nix  | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 6ff181377fcc..d8ff25909dd5 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -9,8 +9,16 @@ let
   cfg = config.services.pdns-recursor;
 
   oneOrMore  = type: with types; either type (listOf type);
-  valueType  = with types; oneOf [ int str bool path ];
-  configType = with types; attrsOf (nullOr (oneOrMore valueType));
+  valueType  = with types; oneOf [ int str bool path ]
+    // { description = "setting type (integer, string, bool or path)"; };
+  configType = with types; attrsOf (nullOr (oneOrMore valueType))
+    // { description = ''
+          recursor.conf configuration type. The format consists of an
+          attribute set of settings. Each setting can be either `null`,
+          one value or a list of values. The allowed values are integers,
+          strings, booleans or paths.
+         '';
+       };
 
   toBool    = val: if val then "yes" else "no";
   serialize = val: with types;
@@ -149,7 +157,7 @@ in {
       type = types.lines;
       default = "";
       description = ''
-        The content Lua configuration file for PowerDNS Recursor. See
+        The content of the Lua configuration file for PowerDNS Recursor. See
         <link xlink:href="https://doc.powerdns.com/recursor/lua-config/index.html"/>.
       '';
     };
