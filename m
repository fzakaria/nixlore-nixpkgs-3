From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/61] nixos/postgresql: give the plugins option the selectorFunction type
Date: Tue, 10 Apr 2018 18:24:25 +0000
Message-ID: <38698.patch.c3919f5d716c@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/c3919f5d716cb0e2bb6f0652cc0c14af12cf5b0d
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to merge configurations that both define plugins as in:

  mkMerge [
    { services.postgresql.plugins = p: [ p.pg_journal ]; }
    { services.postgresql.plugins = p: [ p.postgis ]; }
  ]

selectorFunction should be moved to lib/types.nix since options like
"plugins" occur in at least 6 other places in NixOS.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/modules/services/databases/postgresql.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index a0e4b71c1d90..a4d24096f1b0 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -31,6 +31,18 @@ let
       ${cfg.extraConfig}
     '';
 
+  # TODO: propose to move this to lib/types.nix
+  # since selector functions are used in at least 6 other options in NixOS.
+  selectorFunction = mkOptionType {
+    name = "selectorFunction";
+    description =
+      "function that takes an attribute set and returns a list " +
+      "containing a selection of the values of the input set";
+    check = select: isFunction select;
+    merge = _loc: defs:
+      as: concatMap (select: select as) (getValues defs);
+  };
+
 in
 
 {
@@ -142,6 +154,7 @@ in
 
       plugins = mkOption {
         default = _: [];
+        type = selectorFunction;
         example = literalExample "p: with p; [ postgis timescaledb ]";
         description = ''
           A function that selects plugins to include in the PostgreSQL server.
