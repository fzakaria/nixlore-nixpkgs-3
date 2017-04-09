From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] exult: Fix macOS build
Date: Sun, 09 Apr 2017 04:30:18 +0000
Message-ID: <24762.patch.9e7faf98838d@nixpkgs.nixlore.dev>
In-Reply-To: <24762@nixpkgs.nixlore.dev>
References: <24762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24762/commits/9e7faf98838dc0c9808c472af95f3f8fb083da8d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/exult/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/exult/default.nix b/pkgs/games/exult/default.nix
index 27ffcf2e742e..649d69c6fe67 100644
--- a/pkgs/games/exult/default.nix
+++ b/pkgs/games/exult/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  makeFlags = [ "DESTDIR=$(out)" ];
+
   postInstall =
     ''
       mkdir -p $out/share/exult/music
