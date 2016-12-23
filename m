From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncurses: Create ABI-version'd libtinfo
Date: Fri, 23 Dec 2016 00:35:06 +0000
Message-ID: <21368.patch.41652f8ce586@nixpkgs.nixlore.dev>
In-Reply-To: <21368@nixpkgs.nixlore.dev>
References: <21368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21368/commits/41652f8ce58680a5cb21540677a27854ea668557
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncurses/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index bbf7d7108dd0..302c86816770 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation rec {
 
     # create libtinfo symlink
     ln -svf $out/lib/libncurses.$dylibtype $out/libtinfo.$dylibtype
+    ln -svf $out/lib/libncurses.$dylibtype.${abiVersion} $out/libtinfo.$dylibtype.${abiVersion}
         
     # move some utilities to $bin
     # these programs are used at runtime and don't really belong in $dev
