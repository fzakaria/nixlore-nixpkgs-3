From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/71] ocamlPackages.llvm: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:32 +0000
Message-ID: <605990.patch.5884cfa24ccb@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/5884cfa24ccbfd3ad4197c8983e6217e213125d0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
