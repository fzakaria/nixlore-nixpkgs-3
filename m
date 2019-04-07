From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux: kernel: Add kernel 4.14 with ck patchset
Date: Sun, 07 Apr 2019 11:24:12 +0000
Message-ID: <59105.patch.47b0957a45e2@nixpkgs.nixlore.dev>
In-Reply-To: <59105@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105/commits/47b0957a45e2050dcbcd683a90fefd90aad06fbd
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../linux/kernel/linux-4.14-ck.nix            | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-4.14-ck.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-4.14-ck.nix b/pkgs/os-specific/linux/kernel/linux-4.14-ck.nix
new file mode 100644
index 000000000000..2f0406ae358e
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-4.14-ck.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPackages, fetchurl, perl, buildLinux, modDirVersionArg ? null, ... } @ args:
+
+with stdenv.lib;
+
+buildLinux (args // rec {
+  version = "4.14.0-ck1";
+
+  # modDirVersion needs to be x.y.z, will automatically add .0 if needed
+
+  # branchVersion needs to be x.y
+  extraMeta.branch = concatStrings (intersperse "." (take 2 (splitString "." version)));
+
+  src = args.fetchFromGitHub {
+    owner  = "ckolivas";
+    repo   = "linux";
+    rev    = "4.14-ck";
+    sha256 = "12v1y4rld79pwc7nfg1sq2sh0xphsl5bd54iklj2qhk4h19z46iy";
+  };
+} // (args.argsOverride or {}))
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c28665f1b61d..b43fdc628bab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15172,6 +15172,13 @@ in
       ];
   };
 
+  linux_4_14_ck = callPackage ../os-specific/linux/kernel/linux-4.14-ck.nix {
+    kernelPatches =
+      [ kernelPatches.bridge_stp_helper
+        kernelPatches.modinst_arg_list_too_long
+      ];
+  };
+
   linux_4_19 = callPackage ../os-specific/linux/kernel/linux-4.19.nix {
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
