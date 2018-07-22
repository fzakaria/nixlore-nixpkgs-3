From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tesseract: split outputs
Date: Sun, 22 Jul 2018 15:05:30 +0000
Message-ID: <43973.patch.c4a730077350@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973/commits/c4a7300773504a6ab09c6da95e64fcde191ffd7c
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tesseract/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
index 7940079d0994..f269c7732b8d 100644
--- a/pkgs/applications/graphics/tesseract/default.nix
+++ b/pkgs/applications/graphics/tesseract/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     sha256 = "11wrpcfl118wxsv2c3w2scznwb48c4547qml42s2bpdz079g8y30";
   };
 
+  outputs = [ "bin" "lib" "data" "dev" "man" "out" ];
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ pkgconfig autoreconfHook ];
@@ -52,8 +54,9 @@ stdenv.mkDerivation rec {
   LIBLEPT_HEADERSDIR = "${leptonica}/include";
 
   postInstall = ''
+    mkdir -p $data/share/tessdata
     for i in ${tessdata}/share/tessdata/*; do
-      ln -s $i $out/share/tessdata;
+      ln -s $i $data/share/tessdata;
     done
   '';
 
