From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/55] lib strings: parse ::-notation for IPv6
Date: Sat, 10 Feb 2018 22:15:09 +0000
Message-ID: <34823.patch.a838a0078158@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/a838a0078158bd4ff1ca8cf6c1dc7adcbffdce0c
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 1636889ea220..a70028b0d828 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -506,7 +506,7 @@ rec {
   */
   fileContents = file: removeSuffix "\n" (builtins.readFile file);
 
-  /* Parse an hexadecimal number to an integer.
+  /* Parse a positive hexadecimal number to an integer.
      '0x' prefix is not allowed.
   */
   hexToInt = hex:
@@ -536,16 +536,19 @@ rec {
 
   /* Parse an IP address to an integer list.
      List length will be either 4 for IPv4, or 8 for IPv6
-     TODO: handle ::-notation for IPv6
   */
   parseIP = str:
     let
       chars = stringToCharacters str;
       ipv6 = builtins.any (x: x == ":") chars;
+      ndots = lib.count (x: x == ":") (stringToCharacters str);
+      missingndots = 9 - ndots; # 2 + (7 - ndots)
+      missingdots = concatStrings (map (_: ":") (lib.range 1 missingndots));
+      ipv6str = replaceStrings [ "::" ] [ missingdots ] str;
     in
     if ipv6
     then
-      let ip = map hexToInt (splitString ":" str); in
+      let ip = map hexToInt (splitString ":" ipv6str); in
       if length ip == 8 && builtins.all (x: 0 <= x && x <= 65535) ip
       then ip
       else throw "Could not convert ${str} to IP."
