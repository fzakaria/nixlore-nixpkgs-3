From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/55] lib strings: add parse/genMAC functions
Date: Sat, 10 Feb 2018 22:15:13 +0000
Message-ID: <34823.patch.47c76ceb2ff4@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/47c76ceb2ff441d66d0c5fef2ab3d4df9c539e19
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 38 ++++++++++++++++++++++----------------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 223a7537dcb6..f392ea7bbe07 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -539,37 +539,43 @@ rec {
 
   /* Parse an IP address to an integer list.
      List length will be either 4 for IPv4, or 8 for IPv6
+     TODO: Parse ::ffff:xxx.xxx.xxx.xxx format
   */
-  parseIP = str:
+  parseIPv6 = str:
     let
-      chars = stringToCharacters str;
-      ipv6 = builtins.any (x: x == ":") chars;
       ndots = lib.count (x: x == ":") (stringToCharacters str);
       missingndots = 9 - ndots; # 2 + (7 - ndots)
       missingdots = concatStrings (map (_: ":") (lib.range 1 missingndots));
       ipv6str = replaceStrings [ "::" ] [ missingdots ] str;
+      ip = map hexToInt (splitString ":" ipv6str);
     in
-    if ipv6
-    then
-      let ip = map hexToInt (splitString ":" ipv6str); in
       if length ip == 8 && builtins.all (x: 0 <= x && x <= 65535) ip
       then ip
-      else throw "Could not convert ${str} to IP."
-    else
-      let ip = map toInt (splitString "." str); in
+      else throw "Could not parse ${str} as IPv6. (note: ::ffff:x.x.x.x notation is not handled for the time being)";
+  parseIPv4 = str:
+    let
+      ip = map toInt (splitString "." str);
+    in
       if length ip == 4 && builtins.all (x: 0 <= x && x <= 255) ip
       then ip
-      else throw "Could not convert ${str} to IP.";
+      else throw "Could not parse ${str} as IPv4.";
+  parseMAC = str:
+    let
+      mac = map hexToInt (splitString ":" str);
+    in
+      if length mac == 6 && builtins.all (x: 0 <= x && x <= 255) mac
+      then mac
+      else throw "Could not parse ${str} as MAC.";
 
   /* Converts an integer list to an IP.
      Input list length has to be either 4 for IPv4, or 8 for IPv6
   */
-  genIP = ip:
+  genIPv6 = ip: concatStringsSep ":" (map intToHex ip);
+  genIPv4 = ip: concatStringsSep "." (map toString ip);
+  genMAC = mac:
     let
-      digits = map toString ip;
-      hexdigits = map intToHex ip;
+      pad = str: if stringLength str == 0 then "00" else if stringLength str == 1 then "0" + str else str;
+      hexify = x: pad (intToHex x);
     in
-      if length ip == 4 then concatStringsSep "." digits
-      else if length ip == 8 then concatStringsSep ":" hexdigits
-      else throw "${toString ip} has neither 4 nor 8 elements and cannot be inferred as IPv4 or IPv6.";
+      concatStringsSep ":" (map hexify mac);
 }
