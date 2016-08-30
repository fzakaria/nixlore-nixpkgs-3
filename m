From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ex: init at 3.7_4.4BSD
Date: Tue, 30 Aug 2016 06:50:28 +0000
Message-ID: <18109.patch.e158e4ab5ba0@nixpkgs.nixlore.dev>
In-Reply-To: <18109@nixpkgs.nixlore.dev>
References: <18109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18109/commits/e158e4ab5ba0950656b68ac0e235f2730ad739c4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ex/3_7_4_4.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/editors/ex/3_7_4_4.nix

diff --git a/pkgs/applications/editors/ex/3_7_4_4.nix b/pkgs/applications/editors/ex/3_7_4_4.nix
new file mode 100644
index 000000000000..c69e8c6dff31
--- /dev/null
+++ b/pkgs/applications/editors/ex/3_7_4_4.nix
@@ -0,0 +1,12 @@
+{ pkgs, fetchurl, stdenv }:
+
+import ./mk_ex.nix {
+  pkgs = pkgs;
+  fetchurl = fetchurl;
+  stdenv   = stdenv;
+  version  = "3.7_4.4BSD";
+  release  = "160705";
+  hash     = "1aj8c4ym8d49p9n851zbda3bw3ym1mgyjilz37bpk3jn2lmikj51";
+  desc     = "The final release of the original vi";
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1be9f8e87e1..7e05369acc0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1510,6 +1510,8 @@ in
 
   ex_3_7 = callPackage ../applications/editors/ex/3_7.nix { };
 
+  ex_3_7_4_4 = callPackage ../applications/editors/ex/3_7_4_4.nix { };
+
   exa = callPackage ../tools/misc/exa { };
 
   exempi = callPackage ../development/libraries/exempi { };
