From: "Lyn" <lynatic@noreply.localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tsme-test: fix build on Linux >=7.2
Date: Tue, 22 Dec 2026 02:22:04 +0000
Message-ID: <605817.patch.6e9acace229d@nixpkgs.nixlore.dev>
In-Reply-To: <605817@nixpkgs.nixlore.dev>
References: <605817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605817/commits/6e9acace229d2232ff7f8d3dd431cfcc89515f85
X-GitHub-Login: lynatic1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222022204.jCdicpLT2qvODrcx2ghRRjG-Ior9esuJu-s3Vhyfl5M@z>

---
 pkgs/os-specific/linux/tsme-test/default.nix  |  3 ++-
 .../linux/tsme-test/fix-linux-7.2-build.patch | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/tsme-test/fix-linux-7.2-build.patch

diff --git a/pkgs/os-specific/linux/tsme-test/default.nix b/pkgs/os-specific/linux/tsme-test/default.nix
index e0ad7f4bc61e..c36a09f7bde5 100644
--- a/pkgs/os-specific/linux/tsme-test/default.nix
+++ b/pkgs/os-specific/linux/tsme-test/default.nix
@@ -26,7 +26,8 @@ stdenv.mkDerivation {
     # include explicitly.
     # https://github.com/torvalds/linux/commit/8b9f3ac5b01db85c6cf74c2c3a71280cc3045c9c
     ./include-slab.patch
-  ];
+  ]
+  ++ lib.optional (kernel.kernelAtLeast "7.2") ./fix-linux-7.2-build.patch;
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
diff --git a/pkgs/os-specific/linux/tsme-test/fix-linux-7.2-build.patch b/pkgs/os-specific/linux/tsme-test/fix-linux-7.2-build.patch
new file mode 100644
index 000000000000..a43f0eb842a8
--- /dev/null
+++ b/pkgs/os-specific/linux/tsme-test/fix-linux-7.2-build.patch
@@ -0,0 +1,22 @@
+--- a/tsme-test.c
++++ b/tsme-test.c
+@@ -17,6 +17,8 @@
+ #include <linux/kobject.h>
+ #include <linux/sysfs.h>
+ 
++#include <asm/cpuid/api.h>
++#include <asm/msr.h>
+ #include <asm/msr-index.h>
+ #include <asm/tlbflush.h>
+ #include <asm/set_memory.h>
+@@ -116,7 +118,9 @@
+ 	if (hmkee_valid)
+ 		mask |= SYSCFG_SME_HMK;
+ 
+-	rdmsrl(0xc0010010, msr);
++	if (rdmsrq_safe(MSR_AMD64_SYSCFG, &msr))
++		return -EIO;
++
+ 	if (debug) {
+ 		pr_notice("SYSCFG status: MSR=%#018llx, mask=%#018llx => %#018llx\n", msr, mask, msr & mask);
+ 	}
