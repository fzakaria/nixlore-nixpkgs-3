From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PINE64: Kernel init
Date: Sat, 09 Apr 2016 00:14:58 +0000
Message-ID: <14548.patch.9ad8040c806d@nixpkgs.nixlore.dev>
In-Reply-To: <14548@nixpkgs.nixlore.dev>
References: <14548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14548/commits/9ad8040c806df01a0b45caff0d8e9fe4c353abf9
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/kernel/linux-pine64.nix | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-pine64.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-pine64.nix b/pkgs/os-specific/linux/kernel/linux-pine64.nix
new file mode 100644
index 000000000000..cf07737f9fdf
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-pine64.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchFromGitHub, perl, buildLinux, ... } @ args:
+
+let
+  rev = "4";
+in import ./generic.nix (args // rec {
+  version = "3.10.65-${rev}-pine64";
+
+  modDirVersion = "3.10.65-v7";
+
+  src = fetchFromGitHub {
+      owner = "longsleep";
+      repo = "linux-pine64";
+      rev = "${version}";
+      sha256 = "1mxxpvfwvs51ank94kbhrqa20fh66qlrpv3mg9vf4jif0cj9ns7c";
+  };
+
+  features.iwlwifi = true;
+
+  extraMeta.hydraPlatforms = [];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5c5f812880e..cf141aa7ecf6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10383,6 +10383,10 @@ in
     kernelPatches = [ kernelPatches.bridge_stp_helper ];
   };
 
+  linux_pine64 = callPackage ../os-specific/linux/kernel/linux-pine64.nix {
+    kernelPatches = [ kernelPatches.bridge_stp_helper ];
+  };
+
   linux_3_10 = callPackage ../os-specific/linux/kernel/linux-3.10.nix {
     kernelPatches = with kernelPatches; [ bridge_stp_helper link_lguest link_apm ]
       ++ lib.optionals ((platform.kernelArch or null) == "mips")
