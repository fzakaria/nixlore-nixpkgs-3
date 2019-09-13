From: "Nathan van Doorn" <nathan@myrtlesoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ape: update to 6.7.180715 and fix build
Date: Fri, 13 Sep 2019 09:12:10 +0000
Message-ID: <68635.patch.0ec242e2f426@nixpkgs.nixlore.dev>
In-Reply-To: <68635@nixpkgs.nixlore.dev>
References: <68635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68635/commits/0ec242e2f4267b2989f1337cf155c05b6fe90a13
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ape/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/ape/default.nix b/pkgs/applications/misc/ape/default.nix
index e78ba2df9993..3f89bb399a76 100644
--- a/pkgs/applications/misc/ape/default.nix
+++ b/pkgs/applications/misc/ape/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
-  version = "6.7-131003";
+  version = "6.7.180715";
 
   buildInputs = [ swiProlog makeWrapper ];
 
@@ -16,14 +16,12 @@ stdenv.mkDerivation rec {
      owner = "Attempto";
      repo = "APE";
      rev = version;
-     sha256 = "0cw47qjg4896kw3vps6rfs02asvscsqvcfdiwgfmqb3hvykb1sdx";
+     sha256 = "1jnr6y4kc6d5rjy6bbbnn4n7rl6ajpvw4xf4067wjh28c9scjwg3";
   };
 
   patchPhase = ''
-    # We move the file first to avoid "same file" error in the default case
-    cp ${lexicon} new_lexicon.pl
-    rm lexicon/clex_lexicon.pl
-    cp new_lexicon.pl lexicon/clex_lexicon.pl
+    # don't try to force /bin/bash
+    sed -i '/SHELL=\/bin\/bash/d' Makefile
   '';
 
   buildPhase = ''
