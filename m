From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coq: add ocamlPackages in passthru
Date: Wed, 17 Oct 2018 11:31:27 +0000
Message-ID: <48617.patch.fa1247675544@nixpkgs.nixlore.dev>
In-Reply-To: <48617@nixpkgs.nixlore.dev>
References: <48617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48617/commits/fa1247675544430e97aa0499ad5073b98cb31817
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might need OCaml packages that are not the one Coq is depending on
but they still need to come from the same package set (same OCaml version).
---
 pkgs/applications/science/logic/coq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 23f1ff85edf0..040d722f9410 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -37,6 +37,8 @@ self = stdenv.mkDerivation {
 
   passthru = {
     inherit coq-version;
+    inherit ocamlPackages;
+    # For compatibility
     inherit (ocamlPackages) ocaml camlp5 findlib num;
     emacsBufferSetup = pkgs: ''
       ; Propagate coq paths to children
