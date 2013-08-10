From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] json wasnt formatted correctly and updating pypi2nix script
Date: Sat, 10 Aug 2013 01:10:38 +0000
Message-ID: <815.patch.274f26620abd@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815/commits/274f26620abde42edc7c89508a3ebb6aa9e2940f
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.json | 2 +-
 pkgs/top-level/python-packages.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.json b/pkgs/top-level/python-packages.json
index 79bc08a839e5..cc345d5c5bc8 100644
--- a/pkgs/top-level/python-packages.json
+++ b/pkgs/top-level/python-packages.json
@@ -106,7 +106,7 @@
       }
     }
   },
-  { "name": "Distutils2"
+  { "name": "Distutils2",
     "doCheck": false
   }
 ]
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 921af9c7b0e0..20033887f454 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -54,13 +54,13 @@ pythonPackages = modules // import ./python-packages-generated.nix {
   };
 
   pypi2nix = buildPythonPackage rec {
-    rev = "f0bed8037538de481fab19af0521cb771c148aff";
+    rev = "e231db7e8874d4543a6f0fffc46c0fffbe6108c5";
     name = "pypi2nix-1.0_${rev}";
 
     src = fetchurl {
       url = "https://github.com/garbas/pypi2nix/tarball/${rev}";
       name = "${name}.tar.bz";
-      sha256 = "14cabnln65v9s3y23dkmbp0zjhbgniyfwmrragwqv3wzi63bvhhk";
+      sha256 = "0wqk6milnagr0b0v8igjp8p25d5y63pki3pkdy7hbgjxvyw8wril";
     };
 
     propagatedBuildInputs = [ pythonPackages."Distutils2-1.0a4" ];
