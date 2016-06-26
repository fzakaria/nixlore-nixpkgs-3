From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] debug.nix: add traceSeq & traceValSeq
Date: Sun, 26 Jun 2016 00:09:16 +0000
Message-ID: <16506.patch.6889f53397ed@nixpkgs.nixlore.dev>
In-Reply-To: <16506@nixpkgs.nixlore.dev>
References: <16506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16506/commits/6889f53397edf4c2e94df67d72ef0b1e7b18d35a
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugging functions that strictly deep-evaluate the argument that should
be traced.
---
 lib/debug.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/debug.nix b/lib/debug.nix
index 2d10d981114c..38612d630b37 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -19,6 +19,10 @@ rec {
   traceXMLVal = x: trace (builtins.toXML x) x;
   traceXMLValMarked = str: x: trace (str + builtins.toXML x) x;
 
+  # strict trace functions (traced structure is fully evaluated and printed)
+  traceSeq = x: y: trace (builtins.deepSeq x x) y;
+  traceValSeq = v: traceVal (builtins.deepSeq v v);
+
   # this can help debug your code as well - designed to not produce thousands of lines
   traceShowVal = x : trace (showVal x) x;
   traceShowValMarked = str: x: trace (str + showVal x) x;
