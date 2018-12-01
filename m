From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] liberationsansnarrow_binary: remove
Date: Sat, 01 Dec 2018 19:25:37 +0000
Message-ID: <51331.patch.0c5697316be7@nixpkgs.nixlore.dev>
In-Reply-To: <51331@nixpkgs.nixlore.dev>
References: <51331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51331/commits/0c5697316be7e8d3abd3a15083b0aeb9a6cfcb5e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fonts/liberationsansnarrow/binary.nix     | 22 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/data/fonts/liberationsansnarrow/binary.nix

diff --git a/pkgs/data/fonts/liberationsansnarrow/binary.nix b/pkgs/data/fonts/liberationsansnarrow/binary.nix
deleted file mode 100644
index f95c08891c85..000000000000
--- a/pkgs/data/fonts/liberationsansnarrow/binary.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, fetchurl, liberationsansnarrow }:
-
-stdenv.mkDerivation rec {
-  version = "1.07.6";
-  name = "liberationsansnarrow-${version}";
-  src = fetchurl {
-    url = https://github.com/liberationfonts/liberation-sans-narrow/files/2579431/liberation-narrow-fonts-ttf-1.07.6.tar.gz;
-    sha256 = "18wya6l20zfjhd96xrikjfz4p58bbhdc7vr8zk4hddgpbydxhyc8";
-  };
-
-  phases = [ "unpackPhase" "installPhase" ];
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp -v $(find . -name '*Narrow*.ttf') $out/share/fonts/truetype
-
-    mkdir -p "$out/doc/${name}"
-    cp -v AUTHORS ChangeLog COPYING License.txt README "$out/doc/${name}" || true
-  '';
-
-  inherit (liberationsansnarrow) meta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 563e5e78d479..778ffe25ffcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15388,7 +15388,6 @@ with pkgs;
   liberation_ttf = liberation_ttf_v2;
 
   liberationsansnarrow = callPackage ../data/fonts/liberationsansnarrow { };
-  liberationsansnarrow_binary = callPackage ../data/fonts/liberationsansnarrow/binary.nix { };
 
   liberastika = callPackage ../data/fonts/liberastika { };
 
