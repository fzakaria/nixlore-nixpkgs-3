From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/55] lib strings: allow adding an integer to a parsed IP
Date: Sat, 10 Feb 2018 22:15:14 +0000
Message-ID: <34823.patch.66e026f3d75f@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/66e026f3d75f4f7cc9f6e3f53c92d388753ffb8e
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index f392ea7bbe07..fbfaf5ade0fd 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -578,4 +578,22 @@ rec {
       hexify = x: pad (intToHex x);
     in
       concatStringsSep ":" (map hexify mac);
+
+  /* Adds an integer to a list modulo a value (used for adding an integer to an
+     IP)
+  */
+  addToIPorMAC = list: i: mod:
+    let
+      normalize = list:
+        let
+          idx = lib.findFirstIndex (x: x >= mod) list;
+          before = lib.take idx list;
+          after = lib.reverseList (lib.take (length list - idx) (lib.reverseList list));
+          nextstep = (lib.init before) ++ [((lib.last before) + 1)] ++ [((head after) - mod)] ++ (tail after);
+        in
+          if idx == -1
+          then list
+          else normalize nextstep;
+    in
+      normalize ((lib.init list) ++ [ ((lib.last list) + i) ]);
 }
