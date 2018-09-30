From: "nek0" <nek0@chelnok.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] set term to fix mono bug
Date: Sun, 30 Sep 2018 01:30:26 +0000
Message-ID: <47545.patch.1f5f1eb7b316@nixpkgs.nixlore.dev>
In-Reply-To: <47545@nixpkgs.nixlore.dev>
References: <47545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47545/commits/1f5f1eb7b3167bbbfb950ce6de3bba181fca94a7
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
index d03630928d39..ae7dd79ec6bc 100644
--- a/pkgs/games/openra/default.nix
+++ b/pkgs/games/openra/default.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
     wrapProgram $out/lib/openra/launch-game.sh \
       --prefix PATH : "${binaries}" \
       --prefix LD_LIBRARY_PATH : "${runtime}"
+      --set TERM "xterm"
 
     mkdir -p $out/bin
     makeWrapper $out/lib/openra/launch-game.sh $out/bin/openra --run "cd $out/lib/openra"
