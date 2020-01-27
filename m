From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib/trivial: Refactor pipe slightly
Date: Mon, 27 Jan 2020 22:38:46 +0000
Message-ID: <78640.patch.8022565db4a7@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640/commits/8022565db4a7f983ad9918990f9bd2e4a2a4a453
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushes the `let` outside too, which should make it a bit faster
---
 lib/trivial.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index a281cd70fb0e..05f928af6f78 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -58,9 +58,8 @@ rec {
      of the next function, and the last function returns the
      final value.
   */
-  pipe = val: functions:
-    let reverseApply = x: f: f x;
-    in builtins.foldl' reverseApply val functions;
+  pipe = let reverseApply = x: f: f x; in
+    builtins.foldl' reverseApply;
   /* note please don’t add a function like `compose = flip pipe`.
      This would confuse users, because the order of the functions
      in the list is not clear. With pipe, it’s obvious that it
