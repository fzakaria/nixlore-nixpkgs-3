From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latex2html: init at 2016
Date: Mon, 06 Mar 2017 10:03:21 +0000
Message-ID: <21802.c284352841@nixpkgs.nixlore.dev>
In-Reply-To: <21802@nixpkgs.nixlore.dev>
References: <21802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21802#issuecomment-284352841
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  I've rebased and force pushed, attempting to address the error @Mic92 mentioned above.
```diff
diff --git a/pkgs/tools/misc/latex2html/default.nix b/pkgs/tools/misc/latex2html/default.nix
index 48976275cb..596a72ee5a 100644
--- a/pkgs/tools/misc/latex2html/default.nix
+++ b/pkgs/tools/misc/latex2html/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, ghostscript, netpbm, texLive, perl }:
+{ stdenv, fetchurl, makeWrapper
+, ghostscript, netpbm, perl }:
 # TODO: withTex
 
 # Ported from Homebrew.
@@ -13,7 +14,9 @@ stdenv.mkDerivation rec {
     sha256 = "028k0ypbq94mlhydf1sbqlphlfl2fhmlzhgqq5jjzihfmccbq7db";
   };
 
-  buildInputs = [ ghostscript netpbm texLive perl ];
+  buildInputs = [ ghostscript netpbm perl ];
+
+  nativeBuildInputs = [ makeWrapper ];
 
   configurePhase = ''
     ./configure \
@@ -22,6 +25,12 @@ stdenv.mkDerivation rec {
       --with-texpath=$out/share/texmf/tex/latex/html
   '';
 
+  postInstall = ''
+    for p in $out/bin/{latex2html,pstoimg}; do \
+      wrapProgram $p --add-flags '--tmp="''${TMPDIR:-/tmp}"'
+    done
+  '';
+
   meta = with stdenv.lib; {
     description = "LaTeX-to-HTML translator";
     longDescription = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a27f47a38..7600887e71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2646,9 +2646,7 @@ with pkgs;
 
   kindlegen = callPackage ../tools/typesetting/kindlegen { };
 
-  latex2html = callPackage ../tools/misc/latex2html {
-    texLive = texlive.combined.scheme-basic;
-  };
+  latex2html = callPackage ../tools/misc/latex2html { };
 
   ldapvi = callPackage ../tools/misc/ldapvi { };
 
```
*Edit*: I've also dropped the `texLive` dependency since I wasn't doing anything with it anyway.
