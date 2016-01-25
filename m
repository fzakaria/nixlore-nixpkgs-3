From: =?utf-8?q?Georges_Dup=C3=A9ron?= <jahvascriptmaniac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added `raco setup` step to racket package, otherwise later runs to `raco pkg install` can try to byte-compile read-only parts of the installation.
Date: Mon, 25 Jan 2016 17:03:10 +0000
Message-ID: <12611.patch.4c4ec67d85eb@nixpkgs.nixlore.dev>
In-Reply-To: <12611@nixpkgs.nixlore.dev>
References: <12611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12611/commits/4c4ec67d85ebc1f9b241263b09cdb600336d3aa8
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 43daec113b96..9e0f23530554 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation rec {
     for p in $(ls $out/bin/) ; do
       wrapProgram $out/bin/$p --set LD_LIBRARY_PATH "${LD_LIBRARY_PATH}";
     done
+    export PATH="$out/bin:$PATH";
+    raco setup;
   '';
 
   meta = with stdenv.lib; {
