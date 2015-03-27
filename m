From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percol: 0.0.8 -> 0.1.0 (now supports python 3)
Date: Fri, 27 Mar 2015 15:40:41 +0000
Message-ID: <7029.patch.3e34b3ea41ab@nixpkgs.nixlore.dev>
In-Reply-To: <7029@nixpkgs.nixlore.dev>
References: <7029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7029/commits/3e34b3ea41ab6f845dff7912d7c1176e79bf75b8
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed13c3e187ba..16df6e93088c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7468,12 +7468,11 @@ let
 
   percol = buildPythonPackage rec {
     name = "percol-${version}";
-    version = "0.0.8";
-    disabled = isPy3k;
+    version = "0.1.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/percol/${name}.tar.gz";
-      sha256 = "169s5mhw1s60qbsd6pkf9bb2x6wfgx8hn8nw9d4qgc68qnnpp2cj";
+      sha256 = "1bchvqf4prdmfm1cg6y2i76kcd3jwmzz5wmlx1zhi7f3asgksjf8";
     };
 
     propagatedBuildInputs = with self; [ modules.curses ];
