From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ex: init at 3.2
Date: Tue, 30 Aug 2016 06:50:25 +0000
Message-ID: <18109.patch.cc1071ccaf25@nixpkgs.nixlore.dev>
In-Reply-To: <18109@nixpkgs.nixlore.dev>
References: <18109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18109/commits/cc1071ccaf2585b8c83f99236d84b539f74a3c54
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ex/3_2.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/editors/ex/3_2.nix

diff --git a/pkgs/applications/editors/ex/3_2.nix b/pkgs/applications/editors/ex/3_2.nix
new file mode 100644
index 000000000000..066bd010ca23
--- /dev/null
+++ b/pkgs/applications/editors/ex/3_2.nix
@@ -0,0 +1,12 @@
+{ pkgs, fetchurl, stdenv }:
+
+import ./mk_ex.nix {
+  pkgs = pkgs;
+  fetchurl = fetchurl;
+  stdenv   = stdenv;
+  version  = "3.2";
+  release  = "160719";
+  hash     = "0c7an0001pmzw7xhhpwzy58wk1c26nq5vwxg8xjz932piwgn3dlc";
+  desc     = "vi version 3.2 (from 3BSD, January 1980)";
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d1b6c3b7c17..ea264aace3be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1504,6 +1504,8 @@ in
 
   ex_2_2 = callPackage ../applications/editors/ex/2_2.nix { };
 
+  ex_3_2 = callPackage ../applications/editors/ex/3_2.nix { };
+
   exa = callPackage ../tools/misc/exa { };
 
   exempi = callPackage ../development/libraries/exempi { };
