From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] frostwire-bin: remove
Date: Mon, 09 Jul 2018 18:47:32 +0000
Message-ID: <43263.patch.3f6888918d1e@nixpkgs.nixlore.dev>
In-Reply-To: <43263@nixpkgs.nixlore.dev>
References: <43263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43263/commits/3f6888918d1e548aee62840455fde20f583d32a3
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../p2p/frostwire/frostwire-bin.nix           | 31 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix

diff --git a/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix b/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
deleted file mode 100644
index bf1545ff3983..000000000000
--- a/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchurl, jre, makeWrapper }:
-
-with stdenv.lib;
-
-stdenv.mkDerivation rec {
-  version = "6.6.7";
-  name = "frostwire-${version}";
-
-  src = fetchurl {
-    url = "https://dl.frostwire.com/frostwire/${version}/frostwire-${version}.noarch.tar.gz";
-    sha256 = "01ah0cwr3ahihfz1xxs0irw4rsa7wjgnlkcqfyg5q9rmzwbnxkyh";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/share/java
-    mv $(ls */*.jar) $out/share/java
-
-    makeWrapper $out/share/java/frostwire $out/bin/frostwire \
-      --prefix PATH : ${jre}/bin/
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = http://www.frostwire.com/;
-    description = "BitTorrent Client and Cloud File Downloader";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ gavin ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4839df604db0..13264b9cc244 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2495,7 +2495,6 @@ with pkgs;
   frescobaldi = callPackage ../misc/frescobaldi {};
 
   frostwire = callPackage ../applications/networking/p2p/frostwire { };
-  frostwire-bin = callPackage ../applications/networking/p2p/frostwire/frostwire-bin.nix { };
 
   ftgl = callPackage ../development/libraries/ftgl { };
 
