From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mxnet: Fix build
Date: Mon, 04 Mar 2019 21:19:21 +0000
Message-ID: <56848.patch.f7e6228b0e89@nixpkgs.nixlore.dev>
In-Reply-To: <56848@nixpkgs.nixlore.dev>
References: <56848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56848/commits/f7e6228b0e89095c09be2d1a3de91eab6eca3034
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mxnet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
index 317f79ebe081..2c8ea30345f3 100644
--- a/pkgs/development/python-modules/mxnet/default.nix
+++ b/pkgs/development/python-modules/mxnet/default.nix
@@ -20,9 +20,9 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace python/setup.py \
-    --replace "graphviz<0.9.0" "graphviz<0.10.0" \
-    --replace "numpy<=1.15.0" "numpy<1.16.0" \
-    --replace "requests<2.19.0" "requests<2.20.0"
+      --replace "graphviz<0.9.0," "graphviz" \
+      --replace "numpy<=1.15.0," "numpy" \
+      --replace "requests<2.19.0," "requests"
   '';
 
   preConfigure = ''
