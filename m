From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/attrsets: add function mapAttrByPath
Date: Tue, 01 Mar 2016 01:22:22 +0000
Message-ID: <13587.patch.bdf9629b5b39@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587/commits/bdf9629b5b392c2af9f22330356f7f15af452c10
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 84f6cb3658b9..d2c67565e214 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -23,6 +23,7 @@ rec {
       then attrByPath (tail attrPath) default e.${attr}
       else default;
 
+
   /* Return if an attribute from nested attribute set exists.
      For instance ["x" "y"] applied to some set e returns true, if e.x.y exists. False
      is returned otherwise. */
@@ -43,6 +44,16 @@ rec {
       [ { name = head attrPath; value = setAttrByPath (tail attrPath) value; } ];
 
 
+  /* Map function f over the value of the attribute described by attrPath.
+     For instance, mapAttrByPath [ "x" "y" ] (a: a+1) { x.y = 1; } returns
+     { x.y = 2; }. If the path doesn’t exist the default value is used. */
+  mapAttrByPath = attrPath: f: default: e:
+    recursiveUpdate e
+      (setAttrByPath attrPath
+        (f (attrByPath attrPath default e)));
+
+
+  /* Like attrByPath, but aborts if the attribute is missing. */
   getAttrFromPath = attrPath: set:
     let errorMsg = "cannot find attribute `" + concatStringsSep "." attrPath + "'";
     in attrByPath attrPath (abort errorMsg) set;
