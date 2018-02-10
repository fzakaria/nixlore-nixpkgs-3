From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/55] lib strings: add genIP (and intToHex) functions
Date: Sat, 10 Feb 2018 22:15:11 +0000
Message-ID: <34823.patch.32c2b0f40f30@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/32c2b0f40f30e57f6977d37731d54bbb700d2c57
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index 8fc2959bb609..33c56f940fc5 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -522,6 +522,21 @@ rec {
     in
       lib.foldl (a: b: a * 16 + b) 0 ints;
 
+  /* Converts an integer to a hexadecimal number (without '0x' prefix).
+  */
+  intToHex = i:
+    let
+      intToHexImpl = i:
+        if i == 0
+        then ""
+        else
+          let mod = a: b: a - (builtins.mul b (builtins.div a b)); in # TODO: really not yet existing?
+          (intToHexImpl (builtins.div i 16) + (builtins.elemAt hexDigits (mod i 16)));
+    in
+    if i == 0
+    then "0"
+    else intToHexImpl i;
+
   /* Parse an IP address to an integer list.
      List length will be either 4 for IPv4, or 8 for IPv6
   */
@@ -545,4 +560,16 @@ rec {
       if length ip == 4 && builtins.all (x: 0 <= x && x <= 255) ip
       then ip
       else throw "Could not convert ${str} to IP.";
+
+  /* Converts an integer list to an IP.
+     Input list length has to be either 4 for IPv4, or 8 for IPv6
+  */
+  genIP = ip:
+    let
+      digits = map toString ip;
+      hexdigits = map intToHex ip;
+    in
+      if length ip == 4 then concatStringsSep "." digits
+      else if length ip == 8 then concatStringsSep ":" hexdigits
+      else throw "${toString ip} has neither 4 nor 8 elements and cannot be inferred as IPv4 or IPv6.";
 }
