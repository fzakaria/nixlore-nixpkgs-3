From: "uosis" <uosisl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nerdfonts: fix build on MacOS
Date: Fri, 21 Feb 2020 05:43:24 +0000
Message-ID: <80690.patch.7b66ddf61e25@nixpkgs.nixlore.dev>
In-Reply-To: <80690@nixpkgs.nixlore.dev>
References: <80690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80690/commits/7b66ddf61e255eb7784e011f6cebfbe0afa70dde
X-GitHub-Login: uosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerdfonts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
index 8ffd0e3e43fd..bce07508c62d 100644
--- a/pkgs/data/fonts/nerdfonts/default.nix
+++ b/pkgs/data/fonts/nerdfonts/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   patchPhase = ''
     patchShebangs install.sh
     sed -i -e 's|font_dir="\$HOME/.local/share/fonts|font_dir="$out/share/fonts/truetype|g' install.sh
+    sed -i -e 's|font_dir="\$HOME/Library/Fonts|font_dir="$out/share/fonts/truetype|g' install.sh
   '';
   installPhase = ''
     mkdir -p $out/share/fonts/truetype
