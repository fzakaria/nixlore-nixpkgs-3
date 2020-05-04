From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] extend range to 4.08 and 4.09
Date: Mon, 04 May 2020 17:17:20 +0000
Message-ID: <86803.patch.feab72180fdf@nixpkgs.nixlore.dev>
In-Reply-To: <86803@nixpkgs.nixlore.dev>
References: <86803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86803/commits/feab72180fdf32f211da1fa2f8a3fd8160ca48c5
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot test with 4.10 yet
---
 pkgs/development/ocaml-modules/wasm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
index dd7dbc0391c1..8bdf78371ea6 100644
--- a/pkgs/development/ocaml-modules/wasm/default.nix
+++ b/pkgs/development/ocaml-modules/wasm/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, ocaml, findlib, ocamlbuild }:
 
 if !stdenv.lib.versionAtLeast ocaml.version "4.02"
- || stdenv.lib.versionAtLeast ocaml.version "4.08"
+ || stdenv.lib.versionAtLeast ocaml.version "4.10"
 then throw "wasm is not available for OCaml ${ocaml.version}"
 else
 
