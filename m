From: "Tim Williams" <info@timphilipwilliams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CopyQ-2.5.0 - removed redundant code
Date: Tue, 22 Dec 2015 22:04:24 +0000
Message-ID: <11887.patch.62e00e0d03d2@nixpkgs.nixlore.dev>
In-Reply-To: <11887@nixpkgs.nixlore.dev>
References: <11887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11887/commits/62e00e0d03d24c36c18d715a1ecd8b48fce6bb5e
X-GitHub-Login: willtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/copyq/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
index 870ae64c96e7..0892f8899324 100644
--- a/pkgs/applications/misc/copyq/default.nix
+++ b/pkgs/applications/misc/copyq/default.nix
@@ -1,15 +1,15 @@
-{ stdenv, fetchurl, cmake, makeWrapper, qt4, libXfixes, libXtst}:
+{ stdenv, fetchurl, cmake, qt4, libXfixes, libXtst}:
 
 let version = "2.5.0";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   name = "CopyQ-${version}";
   src  = fetchurl {
     url    = "https://github.com/hluk/CopyQ/archive/v${version}.tar.gz";
     sha256 = "7726745056e8d82625531defc75b2a740d3c42131ecce1f3181bc0a0bae51fb1";
   };
 
-  buildInputs = [ cmake makeWrapper qt4 libXfixes libXtst ];
+  buildInputs = [ cmake qt4 libXfixes libXtst ];
 
   meta = with stdenv.lib; {
     homepage    = "https://hluk.github.io/CopyQ";
