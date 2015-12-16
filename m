From: "Mate Kovacs" <mkovaxx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyrr: 0.7.0 to 0.7.2, enable tests
Date: Wed, 16 Dec 2015 05:58:29 +0000
Message-ID: <11760.patch.394ef397ecc2@nixpkgs.nixlore.dev>
In-Reply-To: <11760@nixpkgs.nixlore.dev>
References: <11760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11760/commits/394ef397ecc252b0d0173f28b3cc92169f686774
X-GitHub-Login: mkovaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 433fb88ee2b1..827107cb95b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14898,16 +14898,14 @@ in modules // {
 
   pyrr = buildPythonPackage rec {
     name = "pyrr-${version}";
-    version = "0.7.0";
+    version = "0.7.2";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/pyrr/pyrr-${version}.tar.gz";
-      sha256 = "ddfcd83394e9703138a3c668747df3548a81238d8ab36d4bf6a84d25ea90b2cd";
+      sha256 = "04a65a9fb5c746b41209f55b21abf47a0ef80a4271159d670ca9579d9be3b4fa";
     };
 
-    # ImportError: No module named tests
-    doCheck = false;
-
+    buildInputs = with self; [ setuptools ];
     propagatedBuildInputs = with self; [ multipledispatch numpy ];
 
     meta = {
