From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Don't need to disable check anymore
Date: Mon, 01 Oct 2018 13:46:37 +0000
Message-ID: <47597.patch.4237e140f626@nixpkgs.nixlore.dev>
In-Reply-To: <47597@nixpkgs.nixlore.dev>
References: <47597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47597/commits/4237e140f626d8cd87110925794b3df6e873ba16
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ckb/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/ckb/default.nix b/pkgs/tools/misc/ckb/default.nix
index c2a961d9ed5d..8bad7588179d 100644
--- a/pkgs/tools/misc/ckb/default.nix
+++ b/pkgs/tools/misc/ckb/default.nix
@@ -48,8 +48,6 @@ stdenv.mkDerivation rec {
 
   ];
 
-  doCheck = false;
-
   meta = with stdenv.lib; {
     description = "Driver and configuration tool for Corsair keyboards and mice";
     homepage = https://github.com/ckb-next/ckb-next;
