From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bashSnippets: Fix man pages
Date: Sat, 15 Jul 2017 18:58:18 +0000
Message-ID: <27408.patch.1b38aaa0a25e@nixpkgs.nixlore.dev>
In-Reply-To: <27408@nixpkgs.nixlore.dev>
References: <27408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27408/commits/1b38aaa0a25e8138cfce401d1f7cc278ec321ab4
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bashSnippets/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/bashSnippets/default.nix b/pkgs/applications/misc/bashSnippets/default.nix
index 9a35f01b23d9..ead7d553a0df 100644
--- a/pkgs/applications/misc/bashSnippets/default.nix
+++ b/pkgs/applications/misc/bashSnippets/default.nix
@@ -32,15 +32,13 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p "$out/bin" "$out/man"
+    mkdir -p "$out/bin" "$out/man/man1"
     ./install.sh all
     for file in "$out"/bin/*; do
       wrapProgram "$file" --prefix PATH : "${deps}"
     done
   '';
 
-  outputs = [ "out" "man" ];
-
   meta = with lib; {
     description = "A collection of small bash scripts for heavy terminal users";
     homepage = https://github.com/alexanderepstein/Bash-Snippets;
