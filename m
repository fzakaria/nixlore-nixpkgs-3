From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/44] Change the customOverrides to use the stdenvOverrides instead of the original package set.
Date: Thu, 17 Mar 2016 21:36:09 +0000
Message-ID: <14000.patch.800766fb0b26@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/800766fb0b26991a19b63487dceaf369aec92138
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 66a99847698a..b1d1282d3d64 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -143,7 +143,7 @@ let
       pkgs_7 = pkgs_6 // stdenvOverrides pkgs pkgs_6;
 
       # The overriden, final packages.
-      pkgs =   pkgs_7 // customOverrides pkgs pkgs_6;
+      pkgs =   pkgs_7 // customOverrides pkgs pkgs_7;
     in pkgs;
 
 in
