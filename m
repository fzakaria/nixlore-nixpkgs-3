From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tempita: 0.5.2 -> 0.5.3-2016-09-28
Date: Sun, 29 Apr 2018 23:56:16 +0000
Message-ID: <39692.patch.f71feb9841fc@nixpkgs.nixlore.dev>
In-Reply-To: <39692@nixpkgs.nixlore.dev>
References: <39692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39692/commits/f71feb9841fcae2cf0387e05923305fa52a92de0
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6635721ee958..0055961bbdc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14070,20 +14070,20 @@ in {
   };
 
   tempita = buildPythonPackage rec {
-    version = "0.5.2";
+    version = "0.5.3-2016-09-28";
     name = "tempita-${version}";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/T/Tempita/Tempita-${version}.tar.gz";
-      sha256 = "cacecf0baa674d356641f1d406b8bff1d756d739c46b869a54de515d08e6fc9c";
+    src = pkgs.fetchFromGitHub {
+      owner = "gjhiggins";
+      repo = "tempita";
+      rev = "47414a7c6e46a9a9afe78f0bce2ea299fa84d10";
+      sha256 = "0f33jjjs5rvp7ar2j6ggyfykcrsrn04jaqcq71qfvycf6b7nw3rn";
     };
 
-    disabled = isPy3k;
-
     buildInputs = with self; [ nose ];
 
     meta = {
-      homepage = http://pythonpaste.org/tempita/;
+      homepage = https://github.com/gjhiggins/tempita;
       description = "A very small text templating language";
     };
   };
