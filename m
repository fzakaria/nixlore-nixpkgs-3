From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib/modules: Fix freeform modules when there's no definitions
Date: Mon, 16 Mar 2020 19:03:47 +0000
Message-ID: <82743.patch.e0ded8f4ba15@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743/commits/e0ded8f4ba1529fdde28ff027d370c883864fcc8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix      | 3 ++-
 lib/tests/modules.sh | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index daffe5224ab2..1d2c4a1acbb5 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -104,7 +104,8 @@ rec {
                 file = def.file;
                 value = setAttrByPath def.prefix def.value;
               }) merged.unmatchedDefns;
-            in declaredConfig._module.freeformType.merge prefix defs;
+            in if defs == [] then {}
+            else declaredConfig._module.freeformType.merge prefix defs;
 
         in if declaredConfig._module.freeformType == null then declaredConfig
           # Because all definitions that had an associated option ended in
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 848b10e17f67..943deebe3c09 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -213,6 +213,8 @@ checkConfigError 'The option value .* in .* is not of type .*' \
 ## Freeform modules
 # Assigning without a declared option should work
 checkConfigOutput 24 config.value ./freeform-attrsOf.nix ./define-value-string.nix
+# No freeform assigments shouldn't make it error
+checkConfigOutput '{ }' config ./freeform-attrsOf.nix
 # but only if the type matches
 checkConfigError 'The option value .* in .* is not of type .*' config.value ./freeform-attrsOf.nix ./define-value-list.nix
 # and properties should be applied
