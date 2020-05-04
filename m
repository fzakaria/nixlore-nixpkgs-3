From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove upper bound for ocaml
Date: Mon, 04 May 2020 17:17:21 +0000
Message-ID: <86803.patch.0ee168ec4fe1@nixpkgs.nixlore.dev>
In-Reply-To: <86803@nixpkgs.nixlore.dev>
References: <86803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86803/commits/0ee168ec4fe167cc25757738bdb4ed8451cdac30
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review feedback
---
 pkgs/development/ocaml-modules/wasm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
index 8bdf78371ea6..a76fa5eeebe0 100644
--- a/pkgs/development/ocaml-modules/wasm/default.nix
+++ b/pkgs/development/ocaml-modules/wasm/default.nix
@@ -1,7 +1,6 @@
 { stdenv, fetchFromGitHub, ocaml, findlib, ocamlbuild }:
 
 if !stdenv.lib.versionAtLeast ocaml.version "4.02"
- || stdenv.lib.versionAtLeast ocaml.version "4.10"
 then throw "wasm is not available for OCaml ${ocaml.version}"
 else
 
