From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: Handle submodules for type "either"
Date: Sat, 19 Mar 2016 18:11:17 +0000
Message-ID: <14053.patch.154b7a65437d@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053/commits/154b7a65437de23c12e744a76cfa10d0fc6f51ee
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far the "either" type only handled "flat" types, so you couldn't do
something like:

type = either int (submodule {
  options = ...;
});

Not only caused this the submodule's options not being checked but also
not show up in the documentation.

This was something we stumbled on with #13916.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
Cc: @edolstra
---
 lib/types.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index b4d29ac84d28..3495f34804cc 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -246,7 +246,25 @@ rec {
     either = t1: t2: mkOptionType {
       name = "${t1.name} or ${t2.name}";
       check = x: t1.check x || t2.check x;
-      merge = mergeOneOption;
+      merge = loc: defs:
+             if all t1.check (getValues defs) then t1.merge loc defs
+        else if all t2.check (getValues defs) then t2.merge loc defs
+        else throw ( "The option `${showOption loc}' has conflicting"
+                   + " definitions for type either, in"
+                   + " ${showFiles (getFiles defs)}.");
+
+      getSubOptions = prefix: t1.getSubOptions prefix
+                           // t2.getSubOptions prefix;
+
+      getSubModules = concatLists (remove null [
+        t1.getSubModules
+        t2.getSubModules
+      ]);
+
+      substSubModules = m: let
+        maybeDef = def: r: if r == null then def else r;
+      in either (maybeDef t1 (t1.substSubModules m))
+                (maybeDef t2 (t2.substSubModules m));
     };
 
     # Obsolete alternative to configOf.  It takes its option
