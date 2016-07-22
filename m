From: "Kovacsics Robert (NixOS)" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/51] libixp-hg: refactor to fetchurl as fetchg broke
Date: Fri, 22 Jul 2016 12:49:22 +0000
Message-ID: <17172.patch.5a716d450907@nixpkgs.nixlore.dev>
In-Reply-To: <17172@nixpkgs.nixlore.dev>
References: <17172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17172/commits/5a716d4509079e975bd0d277cdc0cc20e990fa03
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libixp-hg/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libixp-hg/default.nix b/pkgs/development/libraries/libixp-hg/default.nix
index 456e1de25dfc..80fe974fcf28 100644
--- a/pkgs/development/libraries/libixp-hg/default.nix
+++ b/pkgs/development/libraries/libixp-hg/default.nix
@@ -1,24 +1,23 @@
-{ stdenv, fetchhg, txt2tags }:
+{ stdenv, fetchurl, unzip, txt2tags }:
 
 stdenv.mkDerivation rec {
   rev = "148";
   version = "hg-2012-12-02";
   name = "libixp-${version}";
 
-  src = fetchhg {
-    url = https://code.google.com/p/libixp/;
-    sha256 = "1nbnh2ff18fsrs28mx4bfgncq1d1nw5dd6iwhwvv5x2g9w7q5vvj";
-    inherit rev;
+  src = fetchurl {
+    url = https://storage.googleapis.com/google-code-archive-source/v2/code.google.com/libixp/source-archive.zip;
+    sha256 = "0kcdvdcrkw6q39v563ncis6d7ini64xbgn5fd3b4aa95fp9sj3is";
   };
 
   configurePhase = ''
    sed -i -e "s|^PREFIX.*=.*$|PREFIX = $out|" config.mk
   '';
 
-  buildInputs = [ txt2tags ];
+  buildInputs = [ unzip txt2tags ];
 
   meta = {
-    homepage = https://code.google.com/p/libixp/;
+    homepage = https://code.google.com/archive/p/libixp/;
     description = "Portable, simple C-language 9P client and server libary";
     maintainers = with stdenv.lib.maintainers; [ kovirobi ];
     license = stdenv.lib.licenses.mit;
