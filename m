From: "Christian Richter" <mail@christian-richter.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uzbl: python path temp fix
Date: Tue, 05 Jul 2016 23:38:30 +0000
Message-ID: <16740.patch.606607458038@nixpkgs.nixlore.dev>
In-Reply-To: <16740@nixpkgs.nixlore.dev>
References: <16740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16740/commits/606607458038cd2a0c8fbada2f117206f6c7a32d
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/uzbl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/uzbl/default.nix b/pkgs/applications/networking/browsers/uzbl/default.nix
index 753fd1ae3c19..046ca9a7a504 100644
--- a/pkgs/applications/networking/browsers/uzbl/default.nix
+++ b/pkgs/applications/networking/browsers/uzbl/default.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     makeFlags="$makeFlags PREFIX=$out"
     makeFlags="$makeFlags PYINSTALL_EXTRA=--prefix=$out"
-    mkdir -p $out/lib/${python3}/site-packages/
-    export PYTHONPATH=$PYTHONPATH:$out/lib/${python3}/site-packages/
+    mkdir -p $out/lib/python3.5/site-packages/
+    export PYTHONPATH=$PYTHONPATH:$out/lib/python3.5/site-packages/
   '';
 
   preFixup = ''
