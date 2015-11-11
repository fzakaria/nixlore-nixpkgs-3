From: "Andrey Pavlov" <couchemar@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.isort: 3.9.6 -> 4.2.2
Date: Wed, 11 Nov 2015 10:38:50 +0000
Message-ID: <10963.patch.0f1e8efdecf4@nixpkgs.nixlore.dev>
In-Reply-To: <10963@nixpkgs.nixlore.dev>
References: <10963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10963/commits/0f1e8efdecf4acbaed7c11f2550c2787372761d9
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb109a8f841f..ecff4e66f45f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8244,21 +8244,20 @@ let
   };
 
   isort = buildPythonPackage rec {
-    name = "isort-3.9.6";
+    name = "isort-4.2.2";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/i/isort/${name}.tar.gz";
-      md5 = "c0f4a7b16fde265f2ff4842c3e1cdd05";
+      sha256 = "0xqxnkli3j69mj1m0i1r9n68bfkdxfcgxi602lqgy491m21q1rpj";
     };
 
     buildInputs = with self; [ mock pytest ];
 
-    propagatedBuildInputs = with self; [ natsort pies ];
-
     meta = {
       description = "A Python utility / library to sort Python imports";
       homepage = https://github.com/timothycrosley/isort;
       license = licenses.mit;
+      maintainers = with maintainers; [ couchemar ];
     };
   };
 
