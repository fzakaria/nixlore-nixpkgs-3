From: "Owen Lynch" <oclynch888@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added TEXMF variable to environment for tex wrappers, fixes #19279
Date: Tue, 25 Sep 2018 21:51:58 +0000
Message-ID: <47370.patch.30dab9e72b52@nixpkgs.nixlore.dev>
In-Reply-To: <47370@nixpkgs.nixlore.dev>
References: <47370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47370/commits/30dab9e72b522564015b64fc90f9cbd3f2bf8b31
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 8a01ac744145..d3ed5be8db8d 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -155,7 +155,8 @@ in buildEnv {
       rm "$link"
       makeWrapper "$target" "$link" \
         --prefix PATH : "$out/bin:${perl}/bin" \
-        --prefix PERL5LIB : "$out/share/texmf/scripts/texlive"
+        --prefix PERL5LIB : "$out/share/texmf/scripts/texlive" \
+        --prefix TEXMF : "$out/share/texmf"
 
       # avoid using non-nix shebang in $target by calling interpreter
       if [[ "$(head -c 2 "$target")" = "#!" ]]; then
