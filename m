From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/71] ocamlPackages.seq: enable structuredAttrs, strictDeps
Date: Tue, 22 Dec 2026 14:04:49 +0000
Message-ID: <605990.patch.2f5283101567@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/2f5283101567de379eb1f7b34a0341c54f33473c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/seq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/seq/default.nix b/pkgs/development/ocaml-modules/seq/default.nix
index e65441f3e047..438c19226127 100644
--- a/pkgs/development/ocaml-modules/seq/default.nix
+++ b/pkgs/development/ocaml-modules/seq/default.nix
@@ -25,4 +25,6 @@ stdenv.mkDerivation {
     cp META $out/lib/ocaml/${ocaml.version}/site-lib/seq
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
 }
