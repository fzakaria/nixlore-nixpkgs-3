From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! xmage: init at 1.4.42V6
Date: Sun, 15 Mar 2020 13:12:08 +0000
Message-ID: <82655.patch.44acb46a7311@nixpkgs.nixlore.dev>
In-Reply-To: <82655@nixpkgs.nixlore.dev>
References: <82655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82655/commits/44acb46a7311796689d483d3b69c1461ec262d77
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xmage/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/xmage/default.nix b/pkgs/games/xmage/default.nix
index 17c6385cde5d..e8b8eb8a9419 100644
--- a/pkgs/games/xmage/default.nix
+++ b/pkgs/games/xmage/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
     sha256 = "14s4885ldi0rplqmab5m775plsqmmm0m89j402caiqm2q9mzvkhd";
   };
 
+  preferLocalBuild = true;
+
   unpackPhase = ''
     ${unzip}/bin/unzip $src
   '';
