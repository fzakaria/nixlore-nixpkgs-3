From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/55] lib strings: handle ipv6's ending in ':'
Date: Sat, 10 Feb 2018 22:15:15 +0000
Message-ID: <34823.patch.2f622a87a9f3@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/2f622a87a9f303d4a6f05c6a0c9a137991d13459
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index fbfaf5ade0fd..c88085f90649 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -547,7 +547,12 @@ rec {
       missingndots = 9 - ndots; # 2 + (7 - ndots)
       missingdots = concatStrings (map (_: ":") (lib.range 1 missingndots));
       ipv6str = replaceStrings [ "::" ] [ missingdots ] str;
-      ip = map hexToInt (splitString ":" ipv6str);
+      # TODO: remove once https://github.com/NixOS/nixpkgs/issues/23681 is fixed
+      ipv6strfix =
+        if lib.last (stringToCharacters ipv6str) == ":"
+        then "${ipv6str}0"
+        else ipv6str;
+      ip = map hexToInt (splitString ":" ipv6strfix);
     in
       if length ip == 8 && builtins.all (x: 0 <= x && x <= 65535) ip
       then ip
