From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] lib/debug: deprecate `traceValIfNot`
Date: Tue, 03 Apr 2018 07:00:47 +0000
Message-ID: <38368.patch.86b498a1b493@nixpkgs.nixlore.dev>
In-Reply-To: <38368@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368/commits/86b498a1b4933f9ab3d9613b873933e72344c1dd
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function is only used in exactly one module and overly specific (`c` must be
a true predicate for `x`, if not, a specific trace is called).
---
 lib/debug.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index fad6b769b39f..16e8710168c3 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -93,9 +93,10 @@ rec {
   traceCall2 = n: f: a: b: let t = n2: x: traceShowValMarked "${n} ${n2}:" x; in t "result" (f (t "arg 1" a) (t "arg 2" b));
   traceCall3 = n: f: a: b: c: let t = n2: x: traceShowValMarked "${n} ${n2}:" x; in t "result" (f (t "arg 1" a) (t "arg 2" b) (t "arg 3" c));
 
-  # FIXME: rename this?
   traceValIfNot = c: x:
-    if c x then true else trace (showVal x) false;
+    trace ( "Warning: `traceValIfNot` is deprecated "
+          + "and will be removed in the next release." )
+    (if c x then true else traceSeq (showVal x) false);
 
   /* Evaluate a set of tests.  A test is an attribute set {expr,
      expected}, denoting an expression and its expected result.  The
