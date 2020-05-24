From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/smartdns: improve settings type description
Date: Sun, 24 May 2020 22:36:32 +0000
Message-ID: <88828.patch.4ed7c0fb41b1@nixpkgs.nixlore.dev>
In-Reply-To: <88828@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828/commits/4ed7c0fb41b16a8fe1c61a51b163458d35719c9f
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/smartdns.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
index f1888af70416..f7e527f2f1a4 100644
--- a/nixos/modules/services/networking/smartdns.nix
+++ b/nixos/modules/services/networking/smartdns.nix
@@ -30,8 +30,13 @@ in {
 
     settings = mkOption {
       type =
-      let atom = oneOf [ str int bool ];
-      in attrsOf (coercedTo atom toList (listOf atom));
+      let
+        atom = oneOf [ str int bool ];
+        oneOrMore = t: coercedTo t toList (listOf t) //
+          { description = "one or a list of ${lib.types.showsPrec 1 t}";
+            precedence = 1;
+          };
+      in attrsOf (oneOrMore atom);
       example = literalExample ''
         {
           bind = ":5353 -no-rule -group example";
