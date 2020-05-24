From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlformat: typo and clarification
Date: Sun, 24 May 2020 18:19:29 +0000
Message-ID: <88799.patch.bd1212313a2f@nixpkgs.nixlore.dev>
In-Reply-To: <88799@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799/commits/bd1212313a2f86118f4b8586f250be20f9a3fb0c
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocamlformat/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix                      | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
index e2e5abedd81a..5b607d3d6c64 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/default.nix
@@ -57,6 +57,10 @@ let
   ];
 in
 
+# Older versions should be removed when their usage decrease
+# This script scraps Github looking for OCamlformat's options and versions usage:
+#  https://gist.github.com/Julow/110dc94308d6078225e0665e3eccd433
+
 rec {
   ocamlformat_0_11_0 = mkOCamlformat rec {
     version = "0.11.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 480af3e6d201..95d44534b50a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9514,7 +9514,7 @@ in
   ocaml-crunch = ocamlPackages.crunch.bin;
 
   inherit (callPackage ../development/tools/ocaml/ocamlformat { })
-    ocamlformat # lastest version
+    ocamlformat # latest version
     ocamlformat_0_11_0 ocamlformat_0_12 ocamlformat_0_13_0 ocamlformat_0_14_0
     ocamlformat_0_14_1 ocamlformat_0_14_2 ocamlformat_0_15_0;
 
