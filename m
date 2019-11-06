From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/modules: Add opaque wrapper functions
Date: Wed, 06 Nov 2019 23:02:03 +0000
Message-ID: <72949.patch.8a954e6f7377@nixpkgs.nixlore.dev>
In-Reply-To: <72949@nixpkgs.nixlore.dev>
References: <72949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72949/commits/8a954e6f737729b96e276b1869be4f8268461a93
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 44db77b5d1c6..6223dfa3dd29 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -497,6 +497,30 @@ rec {
 
   /* Properties. */
 
+  /*
+  These functions wrap/unwrap some value into/from an opaque container that
+  only has a very minimal way of possible interactions. Specifically the
+  container is a function, meaning it's not possible to use // on it or get
+  values from it with .<attrname>
+
+  opaqueWrap :: Any -> OpaqueWrapper
+  opaqueUnwrap :: OpaqueWrapper -> Any
+
+  Examples:
+    > opaqueWrap { x = true; }
+    «lambda @ (string):1:5»
+
+    > opaqueWrap { x = true; } // opaqueWrap { x = false; }
+    error: value is a function while a set was expected
+
+    > opaqueUnwrap (opaqueWrap { x = true; })
+    { x = true; }
+
+  */
+  opaqueWrap = value: { _opaqueWrapper }: value;
+  isOpaqueWrapper = x: builtins.isFunction x && builtins.functionArgs x ? _opaqueWrapper;
+  opaqueUnwrap = wrapper: wrapper { _opaqueWrapper = null; };
+
   mkIf = condition: content:
     { _type = "if";
       inherit condition content;
