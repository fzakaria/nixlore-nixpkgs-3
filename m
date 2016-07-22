From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/51] tdesktop: use parseDrvName to get Qt release version
Date: Fri, 22 Jul 2016 12:49:58 +0000
Message-ID: <17172.patch.3b8d9c97f4e1@nixpkgs.nixlore.dev>
In-Reply-To: <17172@nixpkgs.nixlore.dev>
References: <17172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17172/commits/3b8d9c97f4e15da09f7e24b2f89fc05c8582e333
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #16559
---
 .../telegram/tdesktop/default.nix             | 23 ++-----------------
 1 file changed, 2 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
index 70eedeb42d38..461e755505c0 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
@@ -9,29 +9,10 @@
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
-  extractVersion = ver:
-    let suffix = findFirstIndex (x: x == "-") (lib.stringToCharacters ver);
-    in if suffix == null then ver else lib.substring 0 suffix ver;
-
   system-x86_64 = lib.elem stdenv.system lib.platforms.x86_64;
   packagedQt = "5.6.0";
-  systemQt = extractVersion qtbase.version;
+  # Hacky: split "1.2.3-4" into "1.2.3" and "4"
+  systemQt = (builtins.parseDrvName qtbase.version).name;
 
 in stdenv.mkDerivation rec {
   name = "telegram-desktop-${version}";
