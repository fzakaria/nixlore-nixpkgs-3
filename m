From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib/types: Allow types to have better mismatch messages
Date: Mon, 27 Jan 2020 22:38:47 +0000
Message-ID: <78640.patch.c18597f177ca@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640/commits/c18597f177ca10b4261dda682575ec8cd4631c07
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 3 ++-
 lib/types.nix   | 5 ++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 2b1faf4f0c28..f62f85c26534 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -412,7 +412,8 @@ rec {
       if isDefined then
         foldl' (res: def:
           if type.check def.value then res
-          else throw "The option value `${showOption loc}' in `${def.file}' is not of type `${type.description}'."
+          else throw ("The option value `${showOption loc}' in `${def.file}' is not of type `${type.description}'. "
+            + (type.checkFailedMessage or (x: "")) def.value)
         ) (type.merge loc defsFinal) defsFinal
       else
         # (nixos-option detects this specific error message and gives it special
diff --git a/lib/types.nix b/lib/types.nix
index 6fd6de7e1fd9..a55c402321c4 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -58,6 +58,9 @@ rec {
     , # Function applied to each definition that should return true if
       # its type-correct, false otherwise.
       check ? (x: true)
+    , # Function for additional error message in case the type check fails for
+      # a value. Ideally includes type-related recovery hints
+      checkFailedMessage ? (x: "")
     , # Merge a list of definitions together into a single value.
       # This function is called with two arguments: the location of
       # the option in the configuration as a list of strings
@@ -93,7 +96,7 @@ rec {
       functor ? defaultFunctor name
     }:
     { _type = "option-type";
-      inherit name check merge emptyValue getSubOptions getSubModules substSubModules typeMerge functor;
+      inherit name check checkFailedMessage merge emptyValue getSubOptions getSubModules substSubModules typeMerge functor;
       description = if description == null then name else description;
     };
 
