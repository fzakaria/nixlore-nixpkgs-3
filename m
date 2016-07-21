From: "Kovacsics Robert (NixOS)" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libixp-hg: refactor to fetchurl as fetchg broke
Date: Thu, 21 Jul 2016 18:31:36 +0000
Message-ID: <17155.patch.cb6fd6eaed5e@nixpkgs.nixlore.dev>
In-Reply-To: <17155@nixpkgs.nixlore.dev>
References: <17155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17155/commits/cb6fd6eaed5e1d130e63c2b61f07d06c9819040a
X-GitHub-Login: KoviRobi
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
