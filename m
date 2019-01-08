From: "Yochai Meir" <yochai@titat.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] culmus: add .otf, .pfa and .afm files
Date: Tue, 08 Jan 2019 09:56:48 +0000
Message-ID: <53638.patch.b3b769429d56@nixpkgs.nixlore.dev>
In-Reply-To: <53638@nixpkgs.nixlore.dev>
References: <53638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53638/commits/b3b769429d56195cfceb109d9c75f94b8df3010c
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/culmus/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/culmus/default.nix b/pkgs/data/fonts/culmus/default.nix
index 299e1bcf5a78..c0e270f84b7a 100644
--- a/pkgs/data/fonts/culmus/default.nix
+++ b/pkgs/data/fonts/culmus/default.nix
@@ -2,12 +2,15 @@
 
 let
   version = "0.133";
-in fetchzip {
+in stdenv.mkDerivation {
   name = "culmus-${version}";
 
-  url = "mirror://sourceforge/culmus/culmus/${version}/culmus-${version}.tar.gz";
-
-  postFetch = ''
+  src = fetchzip {
+    url = "mirror://sourceforge/culmus/culmus/${version}/culmus-${version}.tar.gz";
+    sha256 = "c0c6873742d07544f6bacf2ad52eb9cb392974d56427938dc1dfbc8399c64d05";
+  }
+  
+  installPhase = ''
     tar -xzvf $downloadedFile --strip-components=1
     mkdir -p $out/share/fonts/{truetype,type1}
     cp -v *.pfa $out/share/fonts/type1/
@@ -18,7 +21,7 @@ in fetchzip {
     cp -v fonts.scale-ttf $out/share/fonts/truetype/fonts.scale
   '';
 
-  sha256 = "1lvwv15lpk4cqarh2ncl83c43fmqxnzqaqzfm251zkx6svi1l0is";
+  
 
   meta = {
     description = "Culmus Hebrew fonts";
