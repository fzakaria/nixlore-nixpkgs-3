From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/55] lib strings: do not use builtins.div when / exists, same with mul
Date: Sat, 10 Feb 2018 22:15:12 +0000
Message-ID: <34823.patch.989d9038dc2e@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/989d9038dc2ee7868986bb860f1f797a0e7e1722
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 33c56f940fc5..223a7537dcb6 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -530,8 +530,8 @@ rec {
         if i == 0
         then ""
         else
-          let mod = a: b: a - (builtins.mul b (builtins.div a b)); in # TODO: really not yet existing?
-          (intToHexImpl (builtins.div i 16) + (builtins.elemAt hexDigits (mod i 16)));
+          let mod = a: b: a - ((a / b) * b); in # TODO: really not yet existing?
+          (intToHexImpl (i / 16) + (builtins.elemAt hexDigits (mod i 16)));
     in
     if i == 0
     then "0"
