From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfkickers: fix typo in enableParallelBuilding.
Date: Tue, 13 Jun 2017 12:07:31 +0000
Message-ID: <26547.patch.d6452233065e@nixpkgs.nixlore.dev>
In-Reply-To: <26547@nixpkgs.nixlore.dev>
References: <26547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26547/commits/d6452233065eba63cc74380fe5691d204b644dd3
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @bjornfor for spotting this!
---
 pkgs/development/tools/misc/elfkickers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/elfkickers/default.nix b/pkgs/development/tools/misc/elfkickers/default.nix
index 98976b5ab0e9..603f8c0bef60 100644
--- a/pkgs/development/tools/misc/elfkickers/default.nix
+++ b/pkgs/development/tools/misc/elfkickers/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "CC=cc prefix=$(out)" ];
 
-  enableParallelBuildingg = true;
+  enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
     homepage = "http://www.muppetlabs.com/~breadbox/software/elfkickers.html";
