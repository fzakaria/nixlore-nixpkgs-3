From: "Rongsong Shen" <rongsong.shen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] support gdb package in freebsd
Date: Fri, 11 Sep 2015 14:37:31 +0000
Message-ID: <9798.patch.c6980e3b47c5@nixpkgs.nixlore.dev>
In-Reply-To: <9798@nixpkgs.nixlore.dev>
References: <9798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9798/commits/c6980e3b47c5d74f4bf3de79a07a4d92726e5dc4
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 8df9f71c1816..dd641629a9d5 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
 
     license = "GPLv3+";
 
-    platforms = with platforms; linux ++ cygwin;
+    platforms = with platforms; linux ++ cygwin ++ freebsd;
     maintainers = with maintainers; [ pierron ];
   };
 }
