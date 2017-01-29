From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tetex: mark as broken
Date: Sun, 29 Jan 2017 21:38:53 +0000
Message-ID: <22279.patch.c9383971a7ca@nixpkgs.nixlore.dev>
In-Reply-To: <22279@nixpkgs.nixlore.dev>
References: <22279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22279/commits/c9383971a7ca2d6fdc115d6a6b4a822c2ee978dd
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #21770
---
 pkgs/tools/typesetting/tex/tetex/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/typesetting/tex/tetex/default.nix b/pkgs/tools/typesetting/tex/tetex/default.nix
index 83bead83ea3e..59837a4495b6 100644
--- a/pkgs/tools/typesetting/tex/tetex/default.nix
+++ b/pkgs/tools/typesetting/tex/tetex/default.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation {
     matintainers = with maintainers; [ lovek323 ];
     platforms    = platforms.unix;
     hydraPlatforms = [];
+    broken = true; # see issue #21770
   };
 }
 
