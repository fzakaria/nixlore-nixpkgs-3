From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/71] ocamlPackages.llvm: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:32 +0000
Message-ID: <605990.patch.63affaa31abe@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/63affaa31abed40839ee0bfcb86e41b5d7df877a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140432.xv0byR8AphjUi9TIHmntnJuLZMtjBpSxJXaoxQ7GC90@z>

---
 pkgs/development/ocaml-modules/llvm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/llvm/default.nix b/pkgs/development/ocaml-modules/llvm/default.nix
index ced262a7824c..f53fcb3e3f27 100644
--- a/pkgs/development/ocaml-modules/llvm/default.nix
+++ b/pkgs/development/ocaml-modules/llvm/default.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation {
     inherit libllvm;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     inherit (libllvm.meta) license homepage;
     inherit (ocaml.meta) platforms;
