From: "Christian Richter" <mail@christian-richter.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uzbl: Use python3.sitePackages
Date: Tue, 05 Jul 2016 23:38:31 +0000
Message-ID: <16740.patch.3b2c57bdc226@nixpkgs.nixlore.dev>
In-Reply-To: <16740@nixpkgs.nixlore.dev>
References: <16740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16740/commits/3b2c57bdc2261a8323744cbcae17c56e73e4f78f
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/uzbl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/uzbl/default.nix b/pkgs/applications/networking/browsers/uzbl/default.nix
index 046ca9a7a504..6efd53831df4 100644
--- a/pkgs/applications/networking/browsers/uzbl/default.nix
+++ b/pkgs/applications/networking/browsers/uzbl/default.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     makeFlags="$makeFlags PREFIX=$out"
     makeFlags="$makeFlags PYINSTALL_EXTRA=--prefix=$out"
-    mkdir -p $out/lib/python3.5/site-packages/
-    export PYTHONPATH=$PYTHONPATH:$out/lib/python3.5/site-packages/
+    mkdir -p $out/${python3.sitePackages}
+    export PYTHONPATH=$PYTHONPATH:$out/${python3.sitePackages}
   '';
 
   preFixup = ''
