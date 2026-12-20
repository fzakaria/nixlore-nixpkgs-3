From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canon-cups-ufr2: symlink driver into FHS wrapper instead of copying
Date: Sun, 20 Dec 2026 15:29:01 +0000
Message-ID: <605090.patch.5dab1edb1471@nixpkgs.nixlore.dev>
In-Reply-To: <605090@nixpkgs.nixlore.dev>
References: <605090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605090/commits/5dab1edb1471bf13b5523cced739dfe58b6a5c90
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/ca/canon-cups-ufr2/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index 05357462b152..3cbd5052e96b 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -23,6 +23,7 @@
   pkg-config,
   libxml2_13,
   libredirect,
+  lndir,
   ghostscript,
   pkgs,
   zlib,
@@ -232,7 +233,10 @@ buildFHSEnv {
   pname = "canon-cups-ufr2";
   version = version;
   executableName = "canon-cups-ufr2-fhs";
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    lndir
+    makeWrapper
+  ];
 
   # cnrsdrvufr2 and the proprietary helpers it starts are not all part of
   # the source tree we build above.  In particular, some of them use raw
@@ -269,8 +273,7 @@ buildFHSEnv {
   # entry point that CUPS or another helper may invoke directly.
   runScript = "${stdenv.shell} -c 'command=\"$1\"; shift; exec \"$command\" \"$@\"' --";
   extraInstallCommands = ''
-    cp -a ${driver}/. $out/
-    chmod -R u+w $out
+    lndir -silent ${driver} $out
 
     for binary in cnpkmoduleufr2r cnjbigufr2; do
       rm -f $out/bin/$binary
