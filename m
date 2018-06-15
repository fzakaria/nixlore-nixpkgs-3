From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] aliases: add frc aliases
Date: Fri, 15 Jun 2018 02:52:43 +0000
Message-ID: <42060.patch.e917979c1eff@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060/commits/e917979c1eff77cc55df09b8be468c59ddc714c8
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More discussion in https://github.com/NixOS/nixpkgs/commit/ea67004ba220405e9a4415815590b94920af29ff

This readds some attributes that previously referred to chips used in the First
Robotic Competition. arm-frc-linux-gnueabi is the relevant quadruple.
---
 lib/systems/examples.nix   | 7 +++++++
 lib/systems/parse.nix      | 1 +
 pkgs/top-level/aliases.nix | 6 ++++++
 3 files changed, 14 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 31772ba0054d..f21b10b2e65a 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -91,6 +91,13 @@ rec {
   riscv64 = riscv "64";
   riscv32 = riscv "32";
 
+  arm-frc-linux-gnueabi = {
+    config = "arm-frc-linux-gnueabi";
+    platform = {
+      kernelArch = "arm";
+    };
+  };
+
 
   #
   # Darwin
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index d79947ad3dea..fb0436f71024 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -110,6 +110,7 @@ rec {
   vendors = setTypes types.openVendor {
     apple = {};
     pc = {};
+    frc = {};
 
     unknown = {};
   };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fe77a591876f..79d21d27a983 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -310,6 +310,12 @@ mapAliases ({
   forceSystem = system: _:
     (import self.path { localSystem = { inherit system; }; });
 
+  # cross aliases
+  arm-frc-linux-gnueabi-eglibc = pkgsCross.arm-frc-linux-gnueabi.eglibc;
+  arm-frc-linux-gnueabi-linux-api-headers = pkgsCross.arm-frc-linux-gnueabi.buildPackages.linuxHeaders;
+  arm-frc-linux-gnueabi-binutils = pkgsCross.arm-frc-linux-gnueabi.buildPackages.binutils;
+  arm-frc-linux-gnueabi-gcc = pkgsCross.arm-frc-linux-gnueabi.buildPackages.gcc;
+
   inherit (ocaml-ng) # added 2016-09-14
     ocamlPackages_3_10_0 ocamlPackages_3_11_2 ocamlPackages_3_12_1
     ocamlPackages_4_00_1 ocamlPackages_4_01_0 ocamlPackages_4_02
