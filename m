From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] Unbreak eval with nix-1.x
Date: Thu, 14 Mar 2019 21:25:00 +0000
Message-ID: <57667.patch.edbd55fa9a6c@nixpkgs.nixlore.dev>
In-Reply-To: <57667@nixpkgs.nixlore.dev>
References: <57667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57667/commits/edbd55fa9a6c333e29f425f1fb59887baf441075
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the last use of the "placeholder" primop on release-18.09 branch.

Fixes: a57d03fcc33a ("teeworlds: 0.6.4 -> 0.6.5"), which was backported
from master with the "placeholder" primop.
---
 pkgs/games/teeworlds/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
index 58b04821e129..5971ba8ff0d8 100644
--- a/pkgs/games/teeworlds/default.nix
+++ b/pkgs/games/teeworlds/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     # set compiled-in DATA_DIR so resources can be found
     substituteInPlace src/engine/shared/storage.cpp \
       --replace '#define DATA_DIR "data"' \
-                '#define DATA_DIR "${placeholder "out"}/share/teeworlds/data"'
+                "#define DATA_DIR \"$out/share/teeworlds/data\""
   '';
 
   nativeBuildInputs = [ cmake pkgconfig ];
