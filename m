From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ex: init at 3.6
Date: Tue, 30 Aug 2016 06:50:26 +0000
Message-ID: <18109.patch.7c8011f9c779@nixpkgs.nixlore.dev>
In-Reply-To: <18109@nixpkgs.nixlore.dev>
References: <18109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18109/commits/7c8011f9c779fd2fc43b2a37d510415a8d05a398
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ex/3_6.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/editors/ex/3_6.nix

diff --git a/pkgs/applications/editors/ex/3_6.nix b/pkgs/applications/editors/ex/3_6.nix
new file mode 100644
index 000000000000..8f93ff31e87a
--- /dev/null
+++ b/pkgs/applications/editors/ex/3_6.nix
@@ -0,0 +1,12 @@
+{ pkgs, fetchurl, stdenv }:
+
+import ./mk_ex.nix {
+  pkgs = pkgs;
+  fetchurl = fetchurl;
+  stdenv   = stdenv;
+  version  = "3.6";
+  release  = "160723";
+  hash     = "1r3w299cgh176hqgd9g69lrwn4ci8dbqjiygf0k4g8hlx151lrp3";
+  desc     = "vi version 3.6 (from 4.0BSD, November 1980)";
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea264aace3be..8e3c736be651 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1506,6 +1506,8 @@ in
 
   ex_3_2 = callPackage ../applications/editors/ex/3_2.nix { };
 
+  ex_3_6 = callPackage ../applications/editors/ex/3_6.nix { };
+
   exa = callPackage ../tools/misc/exa { };
 
   exempi = callPackage ../development/libraries/exempi { };
