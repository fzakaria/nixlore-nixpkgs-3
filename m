From: "Joe Henry" <joehenry@Joes-MacBook-Pro.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Included darwin in supported platforms for lessc compiler.
Date: Tue, 26 Jul 2016 01:47:35 +0000
Message-ID: <17266.patch.666d98b7ecb8@nixpkgs.nixlore.dev>
In-Reply-To: <17266@nixpkgs.nixlore.dev>
References: <17266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17266/commits/666d98b7ecb87bc15d92ebba389ba2b814f1f7de
X-GitHub-Login: joehenry087
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/lessc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/lessc/default.nix b/pkgs/development/compilers/lessc/default.nix
index 3d7947dae7b6..5caef5b3b66f 100644
--- a/pkgs/development/compilers/lessc/default.nix
+++ b/pkgs/development/compilers/lessc/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     description = "LESS to CSS compiler";
     homepage = http://lesscss.org/;
     license = licenses.asl20;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ pSub ];
   };
 }
