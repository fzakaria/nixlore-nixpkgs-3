From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bashSnippets: Added maintainer and minor quote adjustements
Date: Sat, 15 Jul 2017 18:58:19 +0000
Message-ID: <27408.patch.5ad32e4529c4@nixpkgs.nixlore.dev>
In-Reply-To: <27408@nixpkgs.nixlore.dev>
References: <27408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27408/commits/5ad32e4529c403cd6aa3d623aa0b2421050e9e3e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bashSnippets/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bashSnippets/default.nix b/pkgs/applications/misc/bashSnippets/default.nix
index ead7d553a0df..542450080fea 100644
--- a/pkgs/applications/misc/bashSnippets/default.nix
+++ b/pkgs/applications/misc/bashSnippets/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p "$out/bin" "$out/man/man1"
+    mkdir -p "$out"/bin "$out"/man/man1
     ./install.sh all
     for file in "$out"/bin/*; do
       wrapProgram "$file" --prefix PATH : "${deps}"
@@ -43,6 +43,7 @@ stdenv.mkDerivation {
     description = "A collection of small bash scripts for heavy terminal users";
     homepage = https://github.com/alexanderepstein/Bash-Snippets;
     license = licenses.mit;
+    maintainers = with maintainers; [ infinisil ];
     platforms = platforms.unix;
   };
 }
