From: "Miles Breslin" <milesbreslin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix nnn configuration file
Date: Sun, 23 Feb 2020 08:55:52 +0000
Message-ID: <80878.patch.7fae3b1ca80e@nixpkgs.nixlore.dev>
In-Reply-To: <80878@nixpkgs.nixlore.dev>
References: <80878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80878/commits/7fae3b1ca80e844adfddee837f681916dec90811
X-GitHub-Login: MilesBreslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nnn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
index 67f0b4b39260..576b171aad08 100644
--- a/pkgs/applications/misc/nnn/default.nix
+++ b/pkgs/applications/misc/nnn/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   configFile = optionalString (conf != null) (builtins.toFile "nnn.h" conf);
-  preBuild = optionalString (conf != null) "cp ${configFile} nnn.h";
+  preBuild = optionalString (conf != null) "cp ${configFile} src/nnn.h";
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ readline ncurses ];
