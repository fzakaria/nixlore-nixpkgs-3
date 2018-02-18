From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] arpoison: fix darwin build
Date: Sun, 18 Feb 2018 13:35:43 +0000
Message-ID: <35109.patch.89917da1cbb8@nixpkgs.nixlore.dev>
In-Reply-To: <35109@nixpkgs.nixlore.dev>
References: <35109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35109/commits/89917da1cbb81c4e626c1beeb940923f2cb2ef1c
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/arpoison/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/arpoison/default.nix b/pkgs/tools/networking/arpoison/default.nix
index b60b3059e050..cedd8597870b 100644
--- a/pkgs/tools/networking/arpoison/default.nix
+++ b/pkgs/tools/networking/arpoison/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "0krhszx3s0qwfg4rma5a51ak71nnd9xfs2ibggc3hwiz506s2x37";
   };
 
-  makeFlags = ["CC=cc"];
+  postPatch = "substituteInPlace Makefile --replace gcc cc";
 
   installPhase = ''
     mkdir -p $out/bin $out/share/man/man8
