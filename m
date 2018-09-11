From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib: deprecate some things
Date: Tue, 11 Sep 2018 16:22:33 +0000
Message-ID: <46530.patch.67215819879a@nixpkgs.nixlore.dev>
In-Reply-To: <46530@nixpkgs.nixlore.dev>
References: <46530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46530/commits/67215819879a1dbd1f1dee18a9986e613c909309
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/debug.nix   | 19 +++++++++++--------
 lib/logging.nix | 40 +++++++++++++++++++++++++---------------
 2 files changed, 36 insertions(+), 23 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index 95c02b9615ba..b336d423fec3 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -1,7 +1,7 @@
 { lib }:
 let
   inherit (builtins) attrNames trace substring;
-  inherit (lib) elem;
+  inherit (lib) elem deprecate;
 in
 
 rec {
@@ -33,16 +33,19 @@ rec {
   # -- DEPRECATED --
 
   attrNamesToStr = a:
-    trace ( "Warning: `attrNamesToStr` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use more specific concatenation "
-          + "for your uses (`lib.concat(Map)StringsSep`)." )
+    deprecate {
+      failingAfter = "18.03";
+      what         = "attrNamesToStr";
+      reason       = "please use more specific concatenation function for your uses (`lib.concat(Map)StringsSep`)";
+    }
     (lib.concatStringsSep "; " (map (x: "${x}=") (attrNames a)));
 
   addErrorContextToAttrs = attrs:
-    trace ( "Warning: `addErrorContextToAttrs` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use `builtins.addErrorContext` directly." )
+    deprecate {
+      failingAfter = "18.03";
+      what         = "addErrorContextToAttrs";
+      replacement  = "builtins.addErrorContext";
+    }
     (lib.mapAttrs (a: v: lib.addErrorContext "while evaluating ${a}" v) attrs);
 
 }
diff --git a/lib/logging.nix b/lib/logging.nix
index 52a87d26e7df..5f8119b01ed6 100644
--- a/lib/logging.nix
+++ b/lib/logging.nix
@@ -182,9 +182,11 @@ rec {
   traceShowValMarked = str: x: trace (str + showVal x) x;
 
   showVal = with lib;
-    trace ( "Warning: `showVal` is deprecated "
-          + "and will be removed in the next release, "
-          + "please use `traceSeqN`" )
+    deprecate {
+      failingAfter = "18.03";
+      what         = "showVal";
+      replacement  = "traceSeqN";
+    }
     (let
       modify = v:
         let pr = f: { __pretty = f; val = v; };
@@ -202,14 +204,18 @@ rec {
     in go);
 
   traceXMLVal = x:
-    trace ( "Warning: `traceXMLVal` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use `traceValFn builtins.toXML`." )
+    deprecate {
+      failingAfter = "18.03";
+      what         = "traceXMLVal";
+      replacement  = "traceValFn builtins.toXML";
+    }
     (trace (builtins.toXML x) x);
   traceXMLValMarked = str: x:
-    trace ( "Warning: `traceXMLValMarked` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use `traceValFn (x: str + builtins.toXML x)`." )
+    deprecate {
+      failingAfter = "18.03";
+      what         = "traceXMLValMarked";
+      replacement  = "traceValFn (x: str + builtins.toXML x)";
+    }
     (trace (str + builtins.toXML x) x);
 
   # trace the arguments passed to function and its result
@@ -219,9 +225,11 @@ rec {
   traceCall3 = n: f: a: b: c: let t = n2: x: traceShowValMarked "${n} ${n2}:" x; in t "result" (f (t "arg 1" a) (t "arg 2" b) (t "arg 3" c));
 
   traceValIfNot = c: x:
-    trace ( "Warning: `traceValIfNot` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use `if/then/else` and `traceValSeq 1`.")
+    deprecate {
+      failingAfter = "18.03";
+      what         = "traceValIfNot";
+      reason       = "please use `if/then/else` and `traceValSeq 1` instead";
+    }
     (if c x then true else traceSeq (showVal x) false);
 
   # example: (traceCallXml "myfun" id 3) will output something like
@@ -230,9 +238,11 @@ rec {
   # note: if result doesn't evaluate you'll get no trace at all (FIXME)
   #       args should be printed in any case
   traceCallXml = a:
-    trace ( "Warning: `traceCallXml` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please complain if you use the function regularly." )
+    deprecate {
+      failingAfter = "18.03";
+      what   = "traceCallXml";
+      reason = "complain if you use the function regularly";
+    }
     (if !isInt a then
       traceCallXml 1 "calling ${a}\n"
     else
