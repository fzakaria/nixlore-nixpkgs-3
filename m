From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/51] openmw: fix build
Date: Fri, 22 Jul 2016 12:50:03 +0000
Message-ID: <17172.patch.eb67b15710f6@nixpkgs.nixlore.dev>
In-Reply-To: <17172@nixpkgs.nixlore.dev>
References: <17172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17172/commits/eb67b15710f60e9e4d8cda284286af8a1536b351
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openmw/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
index b6acbeb522ab..6d123fa8bf7f 100644
--- a/pkgs/games/openmw/default.nix
+++ b/pkgs/games/openmw/default.nix
@@ -10,8 +10,8 @@ let
     src = fetchFromGitHub {
       owner = "OpenMW";
       repo = "osg";
-      rev = "a72f43de6e1e4a8191643acb26c3e7138f833798";
-      sha256 = "04x2pjfrdz1kaj4i34zpzrmkk018jnr84rb6z646cz5fin3dapyh";
+      rev = "c0adcc0b43f37931ccb70e3e2b4227c4a86cfaaf";
+      sha256 = "12nrpayms0jl2knkv4kax93si1510hjyl1g3i1b73ydnzhvr3x02";
     };
   });
 in stdenv.mkDerivation rec {
@@ -34,5 +34,6 @@ in stdenv.mkDerivation rec {
     homepage = "http://openmw.org";
     license = licenses.gpl3;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ abbradar ];
   };
 }
