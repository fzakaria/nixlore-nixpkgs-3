From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: resolve conflicts
Date: Thu, 15 Aug 2019 13:53:29 +0000
Message-ID: <66679.patch.693b170ba423@nixpkgs.nixlore.dev>
In-Reply-To: <66679@nixpkgs.nixlore.dev>
References: <66679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66679/commits/693b170ba423707b199224e17c9c4a9ecebb53ca
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 27c956dcd14e..4ee54e139008 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
       mkdir dependencies/common/dictionaries
       for dict in ${builtins.concatStringsSep " " hunspellDictionaries}; do
         for i in "$dict/share/hunspell/"*; do
-          ln -sv $i dependencies/common/dictionaries/
+          ln -svf $i dependencies/common/dictionaries/
         done
       done
 
