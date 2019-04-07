From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux: kernel: Add kernel 4.19 with ck patchset
Date: Sun, 07 Apr 2019 11:24:13 +0000
Message-ID: <59105.patch.b9df92af498e@nixpkgs.nixlore.dev>
In-Reply-To: <59105@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105/commits/b9df92af498e05c0c0c119494fbf86d29454b130
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../linux/kernel/linux-4.19-ck.nix            | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-4.19-ck.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-4.19-ck.nix b/pkgs/os-specific/linux/kernel/linux-4.19-ck.nix
new file mode 100644
index 000000000000..82749754387d
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-4.19-ck.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPackages, fetchFromGitHub, perl, buildLinux, modDirVersionArg ? null, ... } @ args:
+
+with stdenv.lib;
+
+buildLinux (args // rec {
+  version = "4.19.0-ck1";
+
+  # modDirVersion needs to be x.y.z, will automatically add .0 if needed
+
+  # branchVersion needs to be x.y
+  extraMeta.branch = concatStrings (intersperse "." (take 2 (splitString "." version)));
+
+  src = args.fetchFromGitHub {
+    owner  = "ckolivas";
+    repo   = "linux";
+    rev    = "4.19-ck";
+    sha256 = "12vmy4rld79pwc7nfg1sq2sh0xphsl5bd54iklj2qhk4h19z46iy";
+  };
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b43fdc628bab..0101b9769aa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15186,6 +15186,13 @@ in
       ];
   };
 
+  linux_4_19_ck = callPackage ../os-specific/linux/kernel/linux-4.19-ck.nix {
+    kernelPatches =
+      [ kernelPatches.bridge_stp_helper
+        kernelPatches.modinst_arg_list_too_long
+      ];
+  };
+
   linux_5_0 = callPackage ../os-specific/linux/kernel/linux-5.0.nix {
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
