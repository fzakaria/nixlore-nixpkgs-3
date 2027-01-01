From: "A Frederick Christensen" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsseries: correct patchelf failure
Date: Fri, 01 Jan 2027 16:36:25 +0000
Message-ID: <610215.patch.3c5b7ae388e0@nixpkgs.nixlore.dev>
In-Reply-To: <610215@nixpkgs.nixlore.dev>
References: <610215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610215/commits/3c5b7ae388e04d4fa3739e302c0179705324a462
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the patchelf fix is left in "preFixup",
the RPATH for the dsseries libraries does not show
in the final packaged libraries.

Moving the correction from preFixup to postFixup
allows libsane-dsseries.so to be properly loaded
by binaries like scanimage.
---
 pkgs/by-name/ds/dsseries/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ds/dsseries/package.nix b/pkgs/by-name/ds/dsseries/package.nix
index e4db1504d3fe..201ab6c0a3f6 100644
--- a/pkgs/by-name/ds/dsseries/package.nix
+++ b/pkgs/by-name/ds/dsseries/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     cp -dr usr/lib64 $out/lib
   '';
 
-  preFixup = ''
+  postFixup = ''
     for f in `find $out/lib/sane/ -type f`; do
       # Make it possible to find libstdc++.so.6
       patchelf --set-rpath ${lib.getLib stdenv.cc.cc}/lib:$out/lib/sane $f
