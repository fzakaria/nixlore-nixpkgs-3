From: "Matthijs Steen" <emailmatthijs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-serve user added to nix-daemon allowed users
Date: Thu, 17 Dec 2015 12:12:17 +0000
Message-ID: <11784.patch.a8d21a637485@nixpkgs.nixlore.dev>
In-Reply-To: <11784@nixpkgs.nixlore.dev>
References: <11784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11784/commits/a8d21a6374853bf05b1be13cce96352a5aa780fb
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the nix-serve user in the allowed users of the Nix daemon,
it will not have access to the Nix store, which will result in internal server errors.
---
 lib/modules.nix                                 | 12 +++++++++---
 nixos/modules/services/networking/nix-serve.nix |  2 ++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 12ec7004d1ee..0e01f95d69b2 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -390,11 +390,12 @@ rec {
   */
   filterOverrides = defs:
     let
+      defs' = filter (def: def.value._type or "" != "user-defined") defs;
       defaultPrio = 100;
       getPrio = def: if def.value._type or "" == "override" then def.value.priority else defaultPrio;
-      highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
-      strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
-    in concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
+      highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs';
+      strip = def: if def.value._type or "" == "override" || def.value._type or "" == "user-defined" then def // { value = def.value.content; } else def;
+    in concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) (if highestPrio < 1000 then defs else defs');
 
   /* Sort a list of properties.  The sort priority of a property is
      1000 by default, but can be overriden by wrapping the property
@@ -437,6 +438,11 @@ rec {
       inherit condition content;
     };
 
+  mkIfUserDefined = content:
+    { _type = "user-defined";
+      inherit content;
+    };
+
   mkAssert = assertion: message: content:
     mkIf
       (if assertion then true else throw "\nFailed assertion: ${message}")
diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
index 880a1d361dfe..e18c90fefd4d 100644
--- a/nixos/modules/services/networking/nix-serve.nix
+++ b/nixos/modules/services/networking/nix-serve.nix
@@ -66,5 +66,7 @@ in
       description = "Nix-serve user";
       uid = config.ids.uids.nix-serve;
     };
+
+    nix.allowedUsers = mkIfUserDefined [ "nix-serve" ];
   };
 }
