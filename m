From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] trigger-rally: fix build
Date: Fri, 16 Sep 2016 22:32:19 +0000
Message-ID: <18679.patch.8e3ea885e09a@nixpkgs.nixlore.dev>
In-Reply-To: <18679@nixpkgs.nixlore.dev>
References: <18679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18679/commits/8e3ea885e09a261b7d54c8a609f535e4dfc18290
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously failed due to not finding `SDL.h`.

(cherry picked from commit 72f455362c765a2b6de52a3103bec4fbcbc680dc)
---
 pkgs/games/trigger/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/trigger/default.nix b/pkgs/games/trigger/default.nix
index 382edb6908b4..9f7a1844f9ee 100644
--- a/pkgs/games/trigger/default.nix
+++ b/pkgs/games/trigger/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
     sed s,/usr/local,$out, -i bin/*defs
 
     cd src
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${SDL.dev}/include/SDL"
     export makeFlags="$makeFlags prefix=$out"
   '';
 
