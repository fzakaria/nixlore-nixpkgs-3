From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tdesktop: use lib.findFirstIndex
Date: Mon, 27 Jun 2016 19:08:42 +0000
Message-ID: <16559.patch.b4cfde2638eb@nixpkgs.nixlore.dev>
In-Reply-To: <16559@nixpkgs.nixlore.dev>
References: <16559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16559/commits/b4cfde2638eb456c8bd7d8b0647c005107f55086
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/tdesktop/default.nix              | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
index 70eedeb42d38..e39fd4f89157 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
@@ -9,24 +9,8 @@
 }:
 
 let
-  /* Find the index of the first element in the list matching the specified
-     predicate or returns null if no such element exists.
-
-     Example:
-       findFirstIndex (x: x > 3) [ 1 6 4 ]
-       => 1
-  */
-  findFirstIndex = pred: list:
-    # Poor man's Either via a list.
-    let searchFun = old: curr:
-          if lib.isList old then old
-            else if pred curr then [old]
-            else old + 1;
-        res = lib.foldl searchFun 0 list;
-    in if lib.isList res then lib.elemAt res 0 else null;
-
   extractVersion = ver:
-    let suffix = findFirstIndex (x: x == "-") (lib.stringToCharacters ver);
+    let suffix = lib.findFirstIndex (x: x == "-") (lib.stringToCharacters ver);
     in if suffix == null then ver else lib.substring 0 suffix ver;
 
   system-x86_64 = lib.elem stdenv.system lib.platforms.x86_64;
