From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] fix reference in libuv
Date: Tue, 03 Mar 2015 22:09:06 +0000
Message-ID: <6653.patch.eea78e554e03@nixpkgs.nixlore.dev>
In-Reply-To: <6653@nixpkgs.nixlore.dev>
References: <6653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6653/commits/eea78e554e03906524f87406bb3a17d5c5264029
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index b35cf1f7d8d7..47e91675b764 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -8,7 +8,7 @@ let
     description = "A multi-platform support library with a focus on asynchronous I/O";
     homepage    = https://github.com/libuv/libuv;
     maintainers = with maintainers; [ cstrahan ];
-    platforms   = with platforms; linux ++ darwin;
+    platforms   = platforms.linux ++ platforms.darwin;
   };
 
   mkName = stability: version:
