From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] ocamlPackages.wasm_of_ocaml-compiler: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:42 +0000
Message-ID: <604836.patch.01a30870f35a@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/01a30870f35ae4ae6d498b23869896b00b5910e2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225242.Wauj99BO7LgYq5G1DY0b51m8mDZsz9SbPAErema9nW4@z>

---
 pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
index ec2a9b7f369a..f596905b1559 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
@@ -35,6 +35,8 @@ buildDunePackage {
 
   dontStrip = true;
 
+  __structuredAttrs = true;
+
   meta = js_of_ocaml-compiler.meta // {
     description = "Compiler from OCaml bytecode to WebAssembly";
     mainProgram = "wasm_of_ocaml";
