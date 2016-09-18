From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] id3v2: groff -> mandoc
Date: Sun, 18 Sep 2016 22:52:43 +0000
Message-ID: <18750.patch.7d8ba9dca01a@nixpkgs.nixlore.dev>
In-Reply-To: <18750@nixpkgs.nixlore.dev>
References: <18750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18750/commits/7d8ba9dca01aee7248c7b01a7d79646e8ed27878
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/id3v2/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/id3v2/default.nix b/pkgs/applications/audio/id3v2/default.nix
index 6653526c6e2f..e3cd17ff414a 100644
--- a/pkgs/applications/audio/id3v2/default.nix
+++ b/pkgs/applications/audio/id3v2/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, id3lib, groff, zlib}:
+{stdenv, fetchurl, id3lib, zlib, mandoc}:
 
 stdenv.mkDerivation rec {
   name = "id3v2-${version}";
@@ -9,8 +9,12 @@ stdenv.mkDerivation rec {
     sha256 = "1gr22w8gar7zh5pyyvdy7cy26i47l57jp1l1nd60xfwx339zl1c1";
   };
 
-  nativeBuildInputs = [ groff ];
-  buildInputs = [ id3lib zlib ];
+  buildInputs = [ id3lib zlib mandoc ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "nroff -man"  "${mandoc}/bin/mandoc -T man"
+  '';
 
   makeFlags = [ "PREFIX=$(out)" ];
   buildFlags = [ "clean" "all" ];
