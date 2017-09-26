From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bash-supergenpass: nitpicks
Date: Tue, 26 Sep 2017 08:59:16 +0000
Message-ID: <29797.patch.9c62c1ab5fee@nixpkgs.nixlore.dev>
In-Reply-To: <29797@nixpkgs.nixlore.dev>
References: <29797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29797/commits/9c62c1ab5fee36ed583942b160a57cd4c55f81af
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/bash-supergenpass/default.nix    | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/security/bash-supergenpass/default.nix b/pkgs/tools/security/bash-supergenpass/default.nix
index f0a85d7f688d..f85d847f5f95 100644
--- a/pkgs/tools/security/bash-supergenpass/default.nix
+++ b/pkgs/tools/security/bash-supergenpass/default.nix
@@ -1,12 +1,10 @@
-{ stdenv, fetchFromGitHub, makeWrapper, bash, openssl, coreutils, gnugrep }:
+{ stdenv, fetchFromGitHub, makeWrapper, openssl, coreutils, gnugrep }:
 
 stdenv.mkDerivation rec {
   name = "bash-supergenpass-unstable-${version}";
   version = "2012-11-02";
 
-  buildInputs = [
-    makeWrapper
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
   src = fetchFromGitHub {
     owner = "lanzz";
@@ -16,23 +14,21 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp supergenpass.sh "$out/bin/supergenpass"
-    chmod +x "$out/bin/supergenpass"
+    install -m755 -D supergenpass.sh "$out/bin/supergenpass"
     wrapProgram "$out/bin/supergenpass" --prefix PATH : "${stdenv.lib.makeBinPath [ openssl coreutils gnugrep ]}"
   '';
 
   meta = with stdenv.lib; {
     description = "Bash shell-script implementation of SuperGenPass password generation";
     longDescription = ''
-    Bash shell-script implementation of SuperGenPass password generation
-    Usage: ./supergenpass.sh <domain> [ <length> ]
+      Bash shell-script implementation of SuperGenPass password generation
+      Usage: ./supergenpass.sh <domain> [ <length> ]
 
-    Default <length> is 10, which is also the original SuperGenPass default length.
+      Default <length> is 10, which is also the original SuperGenPass default length.
 
-    The <domain> parameter is also optional, but it does not make much sense to omit it.
+      The <domain> parameter is also optional, but it does not make much sense to omit it.
 
-    supergenpass will ask for your master password interactively, and it will not be displayed on your terminal.
+      supergenpass will ask for your master password interactively, and it will not be displayed on your terminal.
     '';
     license = licenses.mit;
     platforms = platforms.linux;
