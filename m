From: "Pradyuman Vig" <me@pmn.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.options.optionAttrSetToDocList: expose declarationPositions
Date: Sat, 26 Dec 2026 09:48:30 +0000
Message-ID: <607575.patch.2f7042e977b8@nixpkgs.nixlore.dev>
In-Reply-To: <607575@nixpkgs.nixlore.dev>
References: <607575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607575/commits/2f7042e977b88aaf6765495b1ed982290872a923
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix                        | 1 +
 lib/tests/misc.nix                     | 6 +++++-
 lib/tests/modules/types-attrTag.nix    | 3 +++
 nixos/lib/make-options-doc/default.nix | 1 +
 4 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..c6afdce0becd 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -580,6 +580,7 @@ rec {
           inherit name;
           description = opt.description or null;
           declarations = filter (x: x != unknownModule) opt.declarations;
+          declarationPositions = filter (pos: pos.file != unknownModule) (opt.declarationPositions or [ ]);
           internal = opt.internal or false;
           visible = if isBool visible then visible else visible == "shallow";
           readOnly = opt.readOnly or false;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e44bf7cee071..7e170020d015 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3638,7 +3638,11 @@ runTests {
           modules = [ module ];
         };
       in
-      filter (o: o.name == "empty-value") (optionAttrSetToDocList eval.options);
+      pipe eval.options [
+        optionAttrSetToDocList
+        (filter (o: o.name == "empty-value"))
+        (map (o: removeAttrs o [ "declarationPositions" ]))
+      ];
     expected = [
       {
         declarations = [ ];
diff --git a/lib/tests/modules/types-attrTag.nix b/lib/tests/modules/types-attrTag.nix
index 167f839c027c..681e021d357c 100644
--- a/lib/tests/modules/types-attrTag.nix
+++ b/lib/tests/modules/types-attrTag.nix
@@ -121,6 +121,9 @@ in
       assert config.merged.extensi-foo == { extensible = "foo"; };
       assert config.merged.extensi-bar == { extensible = "bar"; };
       assert config.docs."submodules.<name>.foo.bar".declarations == [ __curPos.file ];
+      assert
+        lib.catAttrs "file" config.docs."submodules.<name>.foo.bar".declarationPositions
+        == [ __curPos.file ];
       assert config.docs."submodules.<name>.foo.bar".type == "signed integer";
       assert
         lib.length
diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index d92d18957a94..ddd5bccd5b81 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -168,6 +168,7 @@ let
         "name"
         "visible"
         "internal"
+        "declarationPositions"
       ];
     }) optionsList
   );
