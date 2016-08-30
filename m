From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ex: init at 3.7
Date: Tue, 30 Aug 2016 06:50:27 +0000
Message-ID: <18109.patch.f607aced24d2@nixpkgs.nixlore.dev>
In-Reply-To: <18109@nixpkgs.nixlore.dev>
References: <18109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18109/commits/f607aced24d2e45a6a457a8ab6793bc8d0055764
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ex/3_7.nix   | 12 ++++++++++++
 pkgs/applications/editors/ex/mk_ex.nix |  4 ++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/editors/ex/3_7.nix

diff --git a/pkgs/applications/editors/ex/3_7.nix b/pkgs/applications/editors/ex/3_7.nix
new file mode 100644
index 000000000000..97711e79e75f
--- /dev/null
+++ b/pkgs/applications/editors/ex/3_7.nix
@@ -0,0 +1,12 @@
+{ pkgs, fetchurl, stdenv }:
+
+import ./mk_ex.nix {
+  pkgs = pkgs;
+  fetchurl = fetchurl;
+  stdenv   = stdenv;
+  version  = "3.7";
+  release  = "160713";
+  hash     = "19d4vw5kwi651gk4l5nwd0h7a4hh66csn9m5qiblf11lbx9yfg3a";
+  desc     = "The original vi (version 3.7 released in October 1981 on 4.1cBSD)";
+}
+
diff --git a/pkgs/applications/editors/ex/mk_ex.nix b/pkgs/applications/editors/ex/mk_ex.nix
index 6d47ec1d7af5..7e129f590d14 100644
--- a/pkgs/applications/editors/ex/mk_ex.nix
+++ b/pkgs/applications/editors/ex/mk_ex.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
 
   configurePhase = ''
     sed -i 's/^PREFIX.*//' Makefile.in
+
+    # for ex-3.7
+    sed -i 's,PRESERVEDIR=/var/preserve,PRESERVEDIR=/tmp/ex-3.7-preserve,' Makefile.in
+
     sh ./configure
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e3c736be651..b1be9f8e87e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1508,6 +1508,8 @@ in
 
   ex_3_6 = callPackage ../applications/editors/ex/3_6.nix { };
 
+  ex_3_7 = callPackage ../applications/editors/ex/3_7.nix { };
+
   exa = callPackage ../tools/misc/exa { };
 
   exempi = callPackage ../development/libraries/exempi { };
