From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux: kernel: Add kernel 5.0 with ck patchset
Date: Sun, 07 Apr 2019 11:24:14 +0000
Message-ID: <59105.patch.6c8b2d26a876@nixpkgs.nixlore.dev>
In-Reply-To: <59105@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105/commits/6c8b2d26a87688a5f42e5438dde4fd722bb2ff5c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../os-specific/linux/kernel/linux-5.0-ck.nix | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-5.0-ck.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-5.0-ck.nix b/pkgs/os-specific/linux/kernel/linux-5.0-ck.nix
new file mode 100644
index 000000000000..e483f65b6c22
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-5.0-ck.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPackages, fetchFromGitHub, perl, buildLinux, modDirVersionArg ? null, ... } @ args:
+
+with stdenv.lib;
+
+buildLinux (args // rec {
+  version = "5.0.0-ck1";
+
+  # modDirVersion needs to be x.y.z, will automatically add .0 if needed
+
+  # branchVersion needs to be x.y
+  extraMeta.branch = concatStrings (intersperse "." (take 2 (splitString "." version)));
+
+  src = args.fetchFromGitHub {
+    owner  = "ckolivas";
+    repo   = "linux";
+    rev    = "5.0-ck";
+    sha256 = "121my4r1d79pwc7nfg1sq2sh0xphsl5bd54iklj2qhk4h19z46iy";
+  };
+} // (args.argsOverride or {}))
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0101b9769aa4..06eadbe634f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15209,6 +15209,13 @@ in
       ];
   };
 
+  linux_5_0_ck = callPackage ../os-specific/linux/kernel/linux-5.0-ck.nix {
+    kernelPatches =
+      [ kernelPatches.bridge_stp_helper
+        kernelPatches.modinst_arg_list_too_long
+      ];
+  };
+
   linux_testing = callPackage ../os-specific/linux/kernel/linux-testing.nix {
     kernelPatches = [
       kernelPatches.bridge_stp_helper
