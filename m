From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:34 +0000
Message-ID: <8881.patch.41456b15cd5e@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/41456b15cd5e6de11ca84f14c5de25c09c6022d2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/scorched3d/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/scorched3d/default.nix b/pkgs/games/scorched3d/default.nix
index cf55bcd597e2..c68aa8ab69c1 100644
--- a/pkgs/games/scorched3d/default.nix
+++ b/pkgs/games/scorched3d/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     ''
       mkdir -pv mybin
       export PATH=$PATH:$PWD/mybin
-      echo -e "#!/bin/sh\npkg-config openal \"$@\"" > mybin/openal-config
+      echo -e "#!${stdenv.shell}\npkg-config openal \"$@\"" > mybin/openal-config
       chmod +x mybin/openal-config
     '';
 
