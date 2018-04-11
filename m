From: "Yucheng Zhang" <yu@cheng.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: fix LD_LIBRARY_PATH
Date: Wed, 11 Apr 2018 04:04:49 +0000
Message-ID: <38717.patch.6016d3703d2e@nixpkgs.nixlore.dev>
In-Reply-To: <38717@nixpkgs.nixlore.dev>
References: <38717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38717/commits/6016d3703d2eaf82a3a413e4fd9a91930eb0e246
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index e3aa3e8a6f5c..32d24fa88356 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     for p in $(ls $out/bin/) ; do
-      wrapProgram $out/bin/$p --set LD_LIBRARY_PATH "${LD_LIBRARY_PATH}";
+      wrapProgram $out/bin/$p --prefix LD_LIBRARY_PATH ":" "${LD_LIBRARY_PATH}";
     done
   '';
 
