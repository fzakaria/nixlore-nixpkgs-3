From: "Matthew Daiter" <mdaiter8121@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python/pillow: Disable tests on Darwin
Date: Tue, 20 Dec 2016 00:21:09 +0000
Message-ID: <21293.patch.6bce0dc23f2b@nixpkgs.nixlore.dev>
In-Reply-To: <21293@nixpkgs.nixlore.dev>
References: <21293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21293/commits/6bce0dc23f2bb2d21ff9d0bb23091cf40a4f04b5
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 715249f036be..82d5649120d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18871,7 +18871,7 @@ in {
       sha256 = "0ee9975c05602e755ff5000232e0335ba30d507f6261922a658ee11b1cec36d1";
     };
 
-    doCheck = !isPyPy;
+    doCheck = !stdenv.isDarwin && !isPyPy;
 
     # Disable imagefont tests, because they don't work well with infinality:
     # https://github.com/python-pillow/Pillow/issues/1259
