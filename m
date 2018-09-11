From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib: implement logging with log levels
Date: Tue, 11 Sep 2018 16:22:32 +0000
Message-ID: <46530.patch.c0c8c329d66c@nixpkgs.nixlore.dev>
In-Reply-To: <46530@nixpkgs.nixlore.dev>
References: <46530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46530/commits/c0c8c329d66c53bc1c0510d07465d9f8780a9631
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  4 ++--
 lib/logging.nix | 52 +++++++++++++++++++++++++++++++++++++++++++++++--
 lib/trivial.nix | 19 ------------------
 3 files changed, 52 insertions(+), 23 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 361f065fa1b9..c1afc21d404c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -65,7 +65,7 @@ let
       stringLength sub substring tail;
     inherit (trivial) id const concat or and bitAnd bitOr bitXor bitNot
       boolToString mergeAttrs flip mapNullable inNixShell min max
-      importJSON warn info nixpkgsVersion version mod compare
+      importJSON nixpkgsVersion version mod compare
       splitByAndCompare functionArgs setFunctionArgs isFunction;
     inherit (fixedPoints) fix fix' extends composeExtensions
       makeExtensible makeExtensibleWithCustomName;
@@ -123,7 +123,7 @@ let
       unknownModule mkOption;
     inherit (types) isType setType defaultTypeMerge defaultFunctor
       isOptionType mkOptionType;
-    inherit (logging)
+    inherit (logging) /* debug */ info warn fail deprecate
       assertMsg assertOneOf
       traceIf traceVal traceValFn
       traceXMLVal traceXMLValMarked traceSeq traceSeqN traceValSeq
diff --git a/lib/logging.nix b/lib/logging.nix
index 8a0cc52529ea..52a87d26e7df 100644
--- a/lib/logging.nix
+++ b/lib/logging.nix
@@ -1,15 +1,63 @@
-/* Logging. */
+/* Logging, tracing, etc. */
 
 { lib }:
 
 let
   inherit (builtins) trace isAttrs isList isInt
           head substring attrNames;
-  inherit (lib) id elem isFunction;
+  inherit (lib) config id elem isFunction;
 in
 
 rec {
 
+  # -- Logging --
+
+  DEBUG   = 0;
+  INFO    = 1000;
+  WARNING = 2000;
+  ERROR   = 3000;
+
+  showLogLevel = x:
+    if      x >= ERROR   then "ERROR"
+    else if x >= WARNING then "WARNING"
+    else if x >= INFO    then "INFO"
+    else "DEBUG";
+
+  log = level: condition: msg: x:
+    if      condition && level >= (config.throwLevel or ERROR)   then throw msg
+    else if condition && level >= (config.traceLevel or WARNING) then trace "${showLogLevel level}: ${msg}" x
+                                                                 else x;
+
+  debug  = log DEBUG true;
+  info   = log INFO true;
+  warn   = log WARNING true;
+  fail   = log ERROR true;
+
+  deprecate =
+    { silentBefore ? null
+    , failingAfter ? null
+    , what
+    , ...} @ attrs:
+    assert isNull silentBefore
+        || isNull failingAfter
+        || lib.versionOlder silentBefore failingAfter;
+    assert attrs ? reason || attrs ? replacement;
+    let
+      current = config.configVersion or lib.trivial.release;
+
+      explain = lib.concatStringsSep ", " (lib.concatLists [
+        (lib.optional (attrs ? reason) attrs.reason)
+        (lib.optional (attrs ? replacement) "please use `${attrs.replacement}` instead")
+      ]);
+      failMessage = "`${what}` is long deprecated and could be removed at any point without further warnings, ${explain}";
+      warnMessage = "`${what}` is deprecated, ${explain}";
+      warnReason  = "ERROR after ${failingAfter}:\n${warnMessage}";
+      infoReason  = "WARNING after ${silentBefore}: ${warnReason}";
+    in
+    if      !isNull failingAfter && lib.versionAtLeast current failingAfter then lib.fail failMessage
+    else if !isNull silentBefore && lib.versionAtLeast current silentBefore then lib.warn warnReason
+                                                                            else lib.info infoReason;
+
   # -- Tracing --
 
   /* Functions useful for debugging broken nix expressions.
diff --git a/lib/trivial.nix b/lib/trivial.nix
index b1eea0bf1247..185b1e5a7542 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -170,25 +170,6 @@ rec {
   importJSON = path:
     builtins.fromJSON (builtins.readFile path);
 
-
-  ## Warnings
-
-  /* See https://github.com/NixOS/nix/issues/749. Eventually we'd like these
-     to expand to Nix builtins that carry metadata so that Nix can filter out
-     the INFO messages without parsing the message string.
-
-     Usage:
-     {
-       foo = lib.warn "foo is deprecated" oldFoo;
-     }
-
-     TODO: figure out a clever way to integrate location information from
-     something like __unsafeGetAttrPos.
-  */
-  warn = msg: builtins.trace "WARNING: ${msg}";
-  info = msg: builtins.trace "INFO: ${msg}";
-
-
   ## Function annotations
 
   /* Add metadata about expected function arguments to a function.
