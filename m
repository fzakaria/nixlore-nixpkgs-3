From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] lib/types.nix: add `lazyAttrsOf`
Date: Sat, 09 Mar 2019 14:42:12 +0000
Message-ID: <57123.patch.c7d13f083a57@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123/commits/c7d13f083a57ed0c0f2b951876faf10034f8092f
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 8d07b44a8c31..b11bcb436f52 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -291,6 +291,15 @@ rec {
       functor = (defaultFunctor name) // { wrapped = elemType; };
     };
 
+    # Same as attrsOf, but lazy towards attribute values (at the cost of not supporting mkIf and etc)
+    lazyAttrsOf = elemType: attrsOf elemType // {
+      merge = loc: defs: zipAttrsWith (name: defs:
+            (mergeDefinitions (loc ++ [name]) elemType defs).mergedValue
+          )
+          # Push down position info.
+          (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
+    };
+
     # List or attribute set of ...
     loaOf = elemType:
       let
