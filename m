From: "Tom Saeger" <tom.saeger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peco: 0.2.10 -> 0.5.1
Date: Fri, 29 Sep 2017 17:54:33 +0000
Message-ID: <29936.patch.ff771c4908f4@nixpkgs.nixlore.dev>
In-Reply-To: <29936@nixpkgs.nixlore.dev>
References: <29936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29936/commits/ff771c4908f457e62c358b44507086953adc657d
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/peco/default.nix | 58 +++++++++-----------------------
 1 file changed, 16 insertions(+), 42 deletions(-)

diff --git a/pkgs/tools/text/peco/default.nix b/pkgs/tools/text/peco/default.nix
index a58cb87d1db1..8037a720222c 100644
--- a/pkgs/tools/text/peco/default.nix
+++ b/pkgs/tools/text/peco/default.nix
@@ -1,54 +1,28 @@
-{ stdenv, go, fetchgit }:
+{ stdenv, fetchFromGitHub, go, glide, git }:
 
-let
-  go-flags = fetchgit {
-    url = "git://github.com/jessevdk/go-flags";
-    rev = "ef51ed2000ee1721c7153e958511907b844b4a9c";
-    sha256 = "1abzc7ksglicaz6g6nry006vwvflsidvyzyig85pi3p852z6sc2j";
-  };
-  go-runewidth = fetchgit {
-    url = "git://github.com/mattn/go-runewidth";
-    rev = "63c378b851290989b19ca955468386485f118c65";
-    sha256 = "1z5mhfrpqdssn3603vwd95w69z28igwq96lh7b9rrdcx440i822d";
-  };
-  termbox-go = fetchgit {
-    url = "git://github.com/nsf/termbox-go";
-    rev = "bb19a81afd4bc2729799d1fedb19f7bd7ee284cf";
-    sha256 = "1zc8pb594l16yipis6xg2ra84bg315p63wqxa5abyam1y0333sn0";
-  };
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "peco-${version}";
-  version = "0.2.10";
+  version = "0.5.1";
 
-  src = fetchgit {
-    url = "git://github.com/peco/peco";
-    rev = "4952013023ae1d92c10d826e6970c5a68959678d";
-    sha256 = "15blxy6a9ph6hm5wn14p025qidbspjy6hhmp4zbbgpxx2l1x8fpg";
+  src = fetchFromGitHub {
+    owner = "peco";
+    repo = "peco";
+    rev = "v${version}";
+    sha256 = "0jnlpr3nxx8xmjb6w4jlwshzz0p9hlww9919qbkm66afv16k0vm8";
   };
 
-  buildInputs = [ go ];
-
-  sourceRoot = ".";
+  nativeBuildInputs = [ go glide git ];
 
   buildPhase = ''
-    mkdir -p src/github.com/jessevdk/go-flags/
-    ln -s ${go-flags}/* src/github.com/jessevdk/go-flags
-
-    mkdir -p src/github.com/mattn/go-runewidth/
-    ln -s ${go-runewidth}/* src/github.com/mattn/go-runewidth
-
-    mkdir -p src/github.com/nsf/termbox-go/
-    ln -s ${termbox-go}/* src/github.com/nsf/termbox-go
-
-    mkdir -p src/github.com/peco/peco
-    ln -s ${src}/* src/github.com/peco/peco
-
-    export GOPATH=$PWD
-    go build -v -o peco src/github.com/peco/peco/cmd/peco/peco.go
-  ''; # */
+    mkdir -p src
+    glide install
+    mkdir -p ../src/github.com/peco
+    (PECOSRC=$PWD && cd ../src/github.com/peco && ln -s $PECOSRC peco)
+    GOPATH=$PWD/../ go build github.com/peco/peco/cmd/peco
+  '';
 
   installPhase = ''
-    ensureDir $out/bin
+    mkdir -p $out/bin
     cp peco $out/bin
   '';
 
