From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.{warn, info}: add simple helpers
Date: Mon, 15 Aug 2016 17:55:24 +0000
Message-ID: <17762.patch.4dfdb27e001e@nixpkgs.nixlore.dev>
In-Reply-To: <17762@nixpkgs.nixlore.dev>
References: <17762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17762/commits/4dfdb27e001eceb66170757dabc0d7e3ed61ca3d
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nix/issues/749.
---
 lib/trivial.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 21642ca0bdc1..25ce35570fdf 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -98,4 +98,19 @@ rec {
   */
   importJSON = path:
     builtins.fromJSON (builtins.readFile path);
+
+  /* See https://github.com/NixOS/nix/issues/749. Eventually we'd like these
+     to expand to Nix builtins that carry metadata so that Nix can filter out
+     the INFO messages without parsing the message string.
+
+     Usage:
+     {
+       foo = lib.warn "foo is deprecated" oldFoo;
+     }
+
+     TODO: figure out a clever way to integrate location information from
+     something like __unsafeGetAttrPos.
+  */
+  warn = msg: builtins.trace "WARNING: ${msg}";
+  info = msg: builtins.trace "INFO: ${msg}";
 }
