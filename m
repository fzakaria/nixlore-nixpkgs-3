From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-prefetch: date in man page
Date: Thu, 16 Apr 2020 11:20:14 +0000
Message-ID: <85367.patch.081da98199e5@nixpkgs.nixlore.dev>
In-Reply-To: <85367@nixpkgs.nixlore.dev>
References: <85367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85367/commits/081da98199e57a20c32bd842c66f0966f68a5e2d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-prefetch/default.nix                   | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
index 9374200ccc52..5f6b0999ed38 100644
--- a/pkgs/tools/package-management/nix-prefetch/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, lib, fetchFromGitHub, makeWrapper, asciidoc, docbook_xml_dtd_45, git
-, docbook_xsl, libxml2, libxslt, coreutils, gawk, gnugrep, gnused, jq, nix
-, installShellFiles }:
+{ stdenv, fetchFromGitHub, installShellFiles, makeWrapper, asciidoc
+, docbook_xml_dtd_45, git, docbook_xsl, libxml2, libxslt, coreutils, gawk
+, gnugrep, gnused, jq, nix }:
 
-let binPath = lib.makeBinPath [ coreutils gawk git gnugrep gnused jq nix ];
+let
+  binPath = stdenv.lib.makeBinPath [ coreutils gawk git gnugrep gnused jq nix ];
 
 in stdenv.mkDerivation rec {
   pname = "nix-prefetch";
@@ -12,7 +13,11 @@ in stdenv.mkDerivation rec {
     owner = "msteen";
     repo = "nix-prefetch";
     rev = version;
-    sha256 = "0sf910b1m8q6429pyxlvmmgylha9f2a1s3sq3vgqdnb1dparl34r";
+    sha256 = "15h6f743nn6sdq8l771sjxh92cyzqznkcs7szrc7nm066xvx8rd4";
+    # the stat call has to be in a subshell or we get the current date
+    extraPostFetch = ''
+      echo $(stat -c %Y $out) > $out/.timestamp
+    '';
   };
 
   postPatch = ''
@@ -42,7 +47,8 @@ in stdenv.mkDerivation rec {
   dontConfigure = true;
 
   buildPhase = ''
-    a2x -f manpage doc/nix-prefetch.1.asciidoc
+    a2x -a revdate=$(date --date=@$(cat $src/.timestamp) +%d/%m/%Y) \
+      -f manpage doc/nix-prefetch.1.asciidoc
   '';
 
   installPhase = ''
