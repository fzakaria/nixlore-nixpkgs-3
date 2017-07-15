From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bashSnippets: Use makeBinPath instead of using propagatedBuildInputs
Date: Sat, 15 Jul 2017 18:58:17 +0000
Message-ID: <27408.patch.b9a70aef6cab@nixpkgs.nixlore.dev>
In-Reply-To: <27408@nixpkgs.nixlore.dev>
References: <27408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27408/commits/b9a70aef6cab2857489442b85a991ea49d783c38
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/bashSnippets/default.nix             | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/bashSnippets/default.nix b/pkgs/applications/misc/bashSnippets/default.nix
index 0fe6907d3b05..9a35f01b23d9 100644
--- a/pkgs/applications/misc/bashSnippets/default.nix
+++ b/pkgs/applications/misc/bashSnippets/default.nix
@@ -1,7 +1,16 @@
-{ stdenv, fetchFromGitHub
-, curl, netcat, mpv, python, bind, iproute, bc, gitMinimal, ... }:
+{ stdenv, lib, fetchFromGitHub, makeWrapper
+, curl, netcat, mpv, python, bind, iproute, bc, gitMinimal }:
 let
   version = "1.12.0";
+  deps = lib.makeBinPath [
+    curl
+    mpv
+    python
+    bind.dnsutils
+    iproute
+    bc
+    gitMinimal
+  ];
 in
 stdenv.mkDerivation {
   name = "bashSnippets-${version}";
@@ -13,15 +22,7 @@ stdenv.mkDerivation {
     sha256 = "0kx2a8z3jbmmardw9z8fpghbw5mrbz4knb3wdihq35iarcbrddrg";
   };
 
-  propagatedBuildInputs = [
-    curl
-    mpv
-    python
-    bind.dnsutils
-    iproute
-    bc
-    gitMinimal
-  ];
+  buildInputs = [ makeWrapper ];
 
   patchPhase = ''
     patchShebangs install.sh
@@ -33,11 +34,14 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p "$out/bin" "$out/man"
     ./install.sh all
+    for file in "$out"/bin/*; do
+      wrapProgram "$file" --prefix PATH : "${deps}"
+    done
   '';
 
   outputs = [ "out" "man" ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "A collection of small bash scripts for heavy terminal users";
     homepage = https://github.com/alexanderepstein/Bash-Snippets;
     license = licenses.mit;
