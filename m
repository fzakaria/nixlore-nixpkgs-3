From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! vimpager: Init at 2.06 and master
Date: Sat, 30 Mar 2019 12:56:27 +0000
Message-ID: <58580.patch.616c738550d4@nixpkgs.nixlore.dev>
In-Reply-To: <58580@nixpkgs.nixlore.dev>
References: <58580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58580/commits/616c738550d4b8bc13f87d2ef1bf2bdd56e82fc3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vimpager/build.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/vimpager/build.nix b/pkgs/tools/misc/vimpager/build.nix
index 7997768bc12d..e9733c7ef799 100644
--- a/pkgs/tools/misc/vimpager/build.nix
+++ b/pkgs/tools/misc/vimpager/build.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchFromGitHub
+, coreutils
 , sharutils
 , version
 , sha256
@@ -17,12 +18,18 @@ stdenv.mkDerivation rec {
     rev    = "${version}";
   };
 
-  buildInputs = [ sharutils ]; # for uuencode
+  buildInputs = [ coreutils sharutils ]; # for uuencode
 
   makeFlags = [
     "PREFIX=$(out)"
   ];
 
+  buildPhase = ''
+    sed -i 's,/bin/cat,${coreutils}/bin/cat,g' vimpager
+    make
+  '';
+
+
   meta = with stdenv.lib; {
     description = "Use Vim as PAGER";
     homepage    = "https://www.vim.org/scripts/script.php?script_id = 1723";
