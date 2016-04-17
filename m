From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] freeorion: enable parallel building
Date: Sun, 17 Apr 2016 11:53:11 +0000
Message-ID: <14775.patch.756a83191c1c@nixpkgs.nixlore.dev>
In-Reply-To: <14775@nixpkgs.nixlore.dev>
References: <14775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14775/commits/756a83191c1ce3597e9d903e2bd7a89932420e53
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freeorion/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/freeorion/default.nix b/pkgs/games/freeorion/default.nix
index a3b0a11e177f..8c3921c12361 100644
--- a/pkgs/games/freeorion/default.nix
+++ b/pkgs/games/freeorion/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   # cherry pick for acceptable performance https://github.com/freeorion/freeorion/commit/92455f97c28055e296718230d2e3744eccd738ec
   patches = [ ./92455f9.patch ];
 
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     description = "A free, open source, turn-based space empire and galactic conquest (4X) computer game";
     homepage = "http://www.freeorion.org";
