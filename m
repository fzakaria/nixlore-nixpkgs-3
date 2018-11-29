From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] lib: Use `makeExtensibleAttrset` in `makeScope`
Date: Thu, 29 Nov 2018 06:14:22 +0000
Message-ID: <51213.patch.14bfa6df9f44@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213/commits/14bfa6df9f4451fa70eaaa12db7fe456c78e69d6
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 4436c9a5776f..daf92fe88f08 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -192,15 +192,13 @@ rec {
      provided by `newScope' and the set provides a `newScope' attribute
      which can form the parent scope for later package sets. */
   makeScope = newScope: f:
-    let self = f self // {
-          newScope = scope: newScope (self // scope);
-          callPackage = self.newScope {};
-          overrideScope = g: lib.warn
-            "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern."
-            (makeScope newScope (lib.overrides.extends (lib.flip g) f));
-          overrideScope' = g: makeScope newScope (lib.overrides.extends g f);
-          packages = f;
-        };
-    in self;
-
+    lib.overrides.makeExtensibleAttrset (self: super: f self // {
+      newScope = scope: newScope (self // scope);
+      callPackage = self.newScope {};
+      overrideScope = g: lib.warn
+        "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern."
+        (makeScope newScope (lib.overrides.extends (lib.flip g) f));
+      overrideScope' = g: makeScope newScope (lib.overrides.extends g f);
+      packages = f;
+    });
 }
