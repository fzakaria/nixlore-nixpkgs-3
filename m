From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] libsemanage: fix python lib path
Date: Wed, 14 Mar 2018 11:05:01 +0000
Message-ID: <36978.patch.7ff15900f8a5@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978/commits/7ff15900f8a570232c01fba9b33f7c00939c1461
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libsemanage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/libsemanage/default.nix b/pkgs/os-specific/linux/libsemanage/default.nix
index 303853c9ee2f..45222bee6b00 100644
--- a/pkgs/os-specific/linux/libsemanage/default.nix
+++ b/pkgs/os-specific/linux/libsemanage/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     makeFlagsArray+=("DESTDIR=$out")
     makeFlagsArray+=("MAN3DIR=$out/share/man/man3")
     makeFlagsArray+=("MAN5DIR=$out/share/man/man5")
-    makeFlagsArray+=("PYSITEDIR=$out/lib/python2.7/site-packages")
+    makeFlagsArray+=("PYSITEDIR=$out/lib/${python.libPrefix}/site-packages")
   '';
 
   installTargets = [ "install" ] ++ optionals enablePython [ "install-pywrap" ];
