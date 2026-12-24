From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.network.internal: use builtins.filter instead of lists.remove in expandIpv6
Date: Thu, 24 Dec 2026 20:37:57 +0000
Message-ID: <607030.patch.30edba73f8e7@nixpkgs.nixlore.dev>
In-Reply-To: <607030@nixpkgs.nixlore.dev>
References: <607030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607030/commits/30edba73f8e7a672bc030300e6be9b22386a82d4
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index d22b2739c3f4..cfec5fc09446 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -48,7 +48,7 @@ let
     else
       let
         pieces = strings.splitString ":" addr;
-        piecesNoEmpty = lists.remove "" pieces;
+        piecesNoEmpty = builtins.filter (x: x != "") pieces;
         piecesNoEmptyLen = length piecesNoEmpty;
         zeros = genList (_: "0") (ipv6Pieces - piecesNoEmptyLen);
         hasPrefix = strings.hasPrefix "::" addr;
