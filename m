From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages: add metaocamlPackages
Date: Fri, 22 Feb 2019 14:23:07 +0000
Message-ID: <56190.patch.10a66cc2636c@nixpkgs.nixlore.dev>
In-Reply-To: <56190@nixpkgs.nixlore.dev>
References: <56190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56190/commits/10a66cc2636c993a8de44315781a450fbcfa1812
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new metaocamlPackages set which can be used to install
OCaml packages with the BER MetaOCaml compiler.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/top-level/all-packages.nix   | 6 ++++--
 pkgs/top-level/ocaml-packages.nix | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6112ff44e6ec..56d11752cbff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7433,9 +7433,11 @@ in
   };
 
   ocaml-ng = callPackage ./ocaml-packages.nix { };
-  ocaml = ocamlPackages.ocaml;
-
   ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
+  metaocamlPackages = recurseIntoAttrs ocaml-ng.metaocamlPackages;
+
+  ocaml     = ocamlPackages.ocaml;
+  metaocaml = metaocamlPackages.ocaml;
 
   ocamlformat = callPackage ../development/tools/ocaml/ocamlformat { };
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1541bb12ee1b..099e73271706 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1083,4 +1083,6 @@ in let inherit (pkgs) callPackage; in rec
   ocamlPackages_latest = ocamlPackages_4_07;
 
   ocamlPackages = ocamlPackages_4_06;
+
+  metaocamlPackages = mkOcamlPackages (callPackage ../development/compilers/ocaml/ber-metaocaml.nix { });
 }
