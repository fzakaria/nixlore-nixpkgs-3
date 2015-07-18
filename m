From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:42 +0000
Message-ID: <8881.patch.e6a625dea770@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/e6a625dea770cbf037f76673fe99d2b60015e5ec
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/zangband/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/zangband/default.nix b/pkgs/games/zangband/default.nix
index d7b1c1880769..5f8f714bd104 100644
--- a/pkgs/games/zangband/default.nix
+++ b/pkgs/games/zangband/default.nix
@@ -28,7 +28,7 @@ rec {
 
   postInstall = a.fullDepEntry (''
     mv $out/bin/zangband $out/bin/.zangband.real
-    echo '#! /bin/sh
+    echo '#! ${a.tdenv.shell}
       PATH="$PATH:${a.coreutils}/bin"
 
       ZANGBAND_PATH="$HOME/.zangband"
