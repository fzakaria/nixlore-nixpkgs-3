From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] lib/generators: include name in toPretty for derivations
Date: Sat, 17 Mar 2018 15:20:20 +0000
Message-ID: <37252.patch.589d1c5177b1@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/589d1c5177b1a8b0ac27724f5f57db2d4cd9de5b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 3 ++-
 lib/tests/misc.nix | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 73017f2c6796..28c8a96b7c83 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -126,7 +126,8 @@ rec {
       if attrNames v == [ "__pretty" "val" ] && allowPrettyValues
          then v.__pretty v.val
       # TODO: there is probably a better representation?
-      else if v ? type && v.type == "derivation" then "<δ>"
+      else if v ? type && v.type == "derivation" then
+        "<δ:${v.name}>"
       else "{ "
           + libStr.concatStringsSep " " (libAttr.mapAttrsToList
               (name: value:
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index a889eda8c63f..275d9b2e56f8 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -312,7 +312,7 @@ import ./types-simple.nix
       functionArgs = "<λ:{(arg),foo}>";
       list = "[ 3 4 ${function} [ false ] ]";
       attrs = "{ \"foo\" = null; \"foo bar\" = \"baz\"; }";
-      drv = "<δ>";
+      drv = "<δ:test>";
     };
   };
 
