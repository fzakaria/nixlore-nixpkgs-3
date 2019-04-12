From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: improve the implementation of the unique function
Date: Fri, 12 Apr 2019 18:10:18 +0000
Message-ID: <59369.patch.8319ead5947b@nixpkgs.nixlore.dev>
In-Reply-To: <59369@nixpkgs.nixlore.dev>
References: <59369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59369/commits/8319ead5947bb0df46e8e5b706e39676881db5e4
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 9f2ccc00cafe..30d87ece6641 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -633,8 +633,7 @@ rec {
     else
       let
         x = head list;
-        xs = unique (drop 1 list);
-      in [x] ++ remove x xs;
+      in [x] ++ unique (remove x list);
 
   /* Intersects list 'e' and another list. O(nm) complexity.
 
