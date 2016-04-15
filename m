From: "ft" <ft@eecs.berkeley.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added berkeley upc
Date: Fri, 15 Apr 2016 20:30:42 +0000
Message-ID: <14743.patch.a41e700f5131@nixpkgs.nixlore.dev>
In-Reply-To: <14743@nixpkgs.nixlore.dev>
References: <14743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14743/commits/a41e700f51319d9172348a2f60b9eb8636a77713
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/bupc/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/compilers/bupc/default.nix

diff --git a/pkgs/development/compilers/bupc/default.nix b/pkgs/development/compilers/bupc/default.nix
new file mode 100644
index 000000000000..b9519a2e1f36
--- /dev/null
+++ b/pkgs/development/compilers/bupc/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchurl, perl }:
+
+stdenv.mkDerivation rec {
+
+name = "berkeley_upc-2.22.0";
+
+src = fetchurl {
+
+url = "http://upc.lbl.gov/download/release/${name}.tar.gz";
+sha256 = "041l215x8z1cvjcx7kwjdgiaf9rl2d778k6kiv8q09bc68nwd44m";
+
+};
+
+buildInputs = [perl];
+
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e44ac3e0bb4..579dec873989 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5178,6 +5178,8 @@ in
     ocaml = ocaml_4_02;
   };
 
+  bupc = callPackage ../development/compilers/bupc { };
+
   urweb = callPackage ../development/compilers/urweb { };
 
   vala = callPackage ../development/compilers/vala/default.nix { };
