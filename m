From: "Jay Kruer" <jay.kruer@sifive.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add riscv-gnu-toolchain
Date: Wed, 24 Jul 2019 17:25:08 +0000
Message-ID: <65343.patch.e77c969bf05b@nixpkgs.nixlore.dev>
In-Reply-To: <65343@nixpkgs.nixlore.dev>
References: <65343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65343/commits/e77c969bf05b85295afbddc677d59f5b11b9c73f
X-GitHub-Login: jaykru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../compilers/riscv-gnu-toolchain/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++-
 3 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/riscv-gnu-toolchain/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b3104fc4411..75ab9e487a25 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2343,6 +2343,11 @@
     github = "javaguirre";
     name = "Javier Aguirre";
   };
+  jaykru = {
+    email = "j@dank.systems";
+    github = "jaykru";
+    name = "Jay Kruer";
+  };
   jb55 = {
     email = "jb55@jb55.com";
     github = "jb55";
diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/default.nix b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
new file mode 100644
index 000000000000..96d8afdaba74
--- /dev/null
+++ b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, gmp, mpfr, libmpc, wget, curl, texinfo, bison, flex, expat }:
+
+with import <nixpkgs> {};
+stdenv.mkDerivation rec {
+  name = "riscv-gnu-toolchain";
+  
+  buildInputs = [ gmp mpfr libmpc wget curl texinfo bison flex expat ];
+  configureFlags = [ "--enable-multilib" ];
+  hardeningDisable = [ "format" ];
+  src = fetchgit {
+    rev = "1321568527a6ac7d9ad464a425aa3baf11d0f300";
+    url = "git://github.com/riscv/riscv-gnu-toolchain.git";
+    sha256 = "131dgwlr60ilczixpqkdhb5hrjpasgh3yx78nvki7fbrxig5z47a";
+  };
+
+  meta = with stdenv.lib; {
+    description = "GNU toolchain for RISC-V, including GCC";
+    longDescription = "A GNU+Linux multilib (riscv64 and riscv32)
+                       Newlib (libc) cross-compilation toolchain
+                       oriented toward embedded systems
+                       applications";
+    homepage = https://github.com/riscv/riscv-gnu-toolchain;
+    license = licenses.gpl2;
+    maintainers = [ maintainers.jaykru ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79388cefe841..4fc7b049e701 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16012,7 +16012,9 @@ in
   rfkill = callPackage ../os-specific/linux/rfkill { };
 
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
-
+  
+  riscv-gnu-toolchain = callPackage ../development/compilers/riscv-gnu-toolchain {};
+  
   riscv-pk = callPackage ../misc/riscv-pk { };
 
   riscv-pk-with-kernel = riscv-pk.override {
