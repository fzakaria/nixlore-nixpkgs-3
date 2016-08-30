From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ex: init at 2.2
Date: Tue, 30 Aug 2016 06:50:24 +0000
Message-ID: <18109.patch.9eb38651b330@nixpkgs.nixlore.dev>
In-Reply-To: <18109@nixpkgs.nixlore.dev>
References: <18109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18109/commits/9eb38651b330e83d1556d4c7b8f784263fd3fdc9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ex/2_2.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/applications/editors/ex/2_2.nix

diff --git a/pkgs/applications/editors/ex/2_2.nix b/pkgs/applications/editors/ex/2_2.nix
new file mode 100644
index 000000000000..c362a9d5d234
--- /dev/null
+++ b/pkgs/applications/editors/ex/2_2.nix
@@ -0,0 +1,13 @@
+{ pkgs, fetchurl, stdenv }:
+
+import ./mk_ex.nix {
+  pkgs = pkgs;
+  fetchurl = fetchurl;
+  stdenv   = stdenv;
+  version  = "2.2";
+  release  = "160715";
+  hash     = "1afrj2ga03a7i3m1zkxkj3jsa2n6bs8smlpbzj67vdjzfi63wq91";
+  desc     = "vi version 2.2 (from 2BSD, May 1979)";
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a0683835521..8d1b6c3b7c17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1502,6 +1502,8 @@ in
 
   ex_1_1 = callPackage ../applications/editors/ex/1_1.nix { };
 
+  ex_2_2 = callPackage ../applications/editors/ex/2_2.nix { };
+
   exa = callPackage ../tools/misc/exa { };
 
   exempi = callPackage ../development/libraries/exempi { };
