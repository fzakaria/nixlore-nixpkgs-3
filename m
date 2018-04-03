From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] lib/debug: deprecate `traceCallXml`
Date: Tue, 03 Apr 2018 07:00:50 +0000
Message-ID: <38368.patch.a79e8e20c945@nixpkgs.nixlore.dev>
In-Reply-To: <38368@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368/commits/a79e8e20c945a44e4d055ae0687c5abd370a9139
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incompletely documented, and a FIXME/bug that has been there for years.
---
 lib/debug.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index a792806fa79e..36f8c30353a4 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -128,7 +128,9 @@ rec {
   # note: if result doesn't evaluate you'll get no trace at all (FIXME)
   #       args should be printed in any case
   traceCallXml = a:
-    if !isInt a then
+    trace ( "Warning: `traceCallXml` is deprecated "
+          + "and will be removed in the next release." )
+    (if !isInt a then
       traceCallXml 1 "calling ${a}\n"
     else
       let nr = a;
@@ -140,5 +142,5 @@ rec {
           else
             let r = builtins.seq expr expr;
             in trace "${str}\n result:\n${builtins.toXML r}" r
-      );
+      ));
 }
