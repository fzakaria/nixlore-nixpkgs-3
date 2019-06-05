From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_{5_1,testing}: fix bug null pointer dereference
Date: Wed, 05 Jun 2019 19:26:11 +0000
Message-ID: <62737.patch.9059054ef7e4@nixpkgs.nixlore.dev>
In-Reply-To: <62737@nixpkgs.nixlore.dev>
References: <62737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62737/commits/9059054ef7e483dd5d9ceed8f97a546015619d57
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kernel/bug-null-pointer-dereference.patch     | 15 +++++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix         |  5 +++++
 pkgs/top-level/all-packages.nix                   |  2 ++
 3 files changed, 22 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/bug-null-pointer-dereference.patch

diff --git a/pkgs/os-specific/linux/kernel/bug-null-pointer-dereference.patch b/pkgs/os-specific/linux/kernel/bug-null-pointer-dereference.patch
new file mode 100644
index 000000000000..b89ab021a2e0
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/bug-null-pointer-dereference.patch
@@ -0,0 +1,15 @@
+diff --git a/mm/compaction.c b/mm/compaction.c
+# From: Suzuki K Poulose <suzuki.poulose@arm.com>
+# https://lore.kernel.org/lkml/1558711908-15688-1-git-send-email-suzuki.poulose@arm.com/raw
+index 444029da4..368445cc7 100644
+--- a/mm/compaction.c
++++ b/mm/compaction.c
+@@ -1397,7 +1397,7 @@ fast_isolate_freepages(struct compact_control *cc)
+ 				page = pfn_to_page(highest);
+ 				cc->free_pfn = highest;
+ 			} else {
+-				if (cc->direct_compaction) {
++				if (cc->direct_compaction && pfn_valid(min_pfn)) {
+ 					page = pfn_to_page(min_pfn);
+ 					cc->free_pfn = min_pfn;
+ 				}
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index e941cd4ea413..7869deb58da1 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -62,4 +62,9 @@ rec {
     name = "export_kernel_fpu_functions";
     patch = ./export_kernel_fpu_functions.patch;
   };
+
+  bug-null-pointer-dereference = {
+    name = "bug-null-pointer-dereference";
+    patch = ./bug-null-pointer-dereference.patch;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 526bbfcf0355..9e27d1804ac8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15265,6 +15265,7 @@ in
       [ kernelPatches.bridge_stp_helper
         kernelPatches.modinst_arg_list_too_long
         kernelPatches.export_kernel_fpu_functions
+        kernelPatches.bug-null-pointer-dereference
       ];
   };
 
@@ -15273,6 +15274,7 @@ in
       kernelPatches.bridge_stp_helper
       kernelPatches.modinst_arg_list_too_long
       kernelPatches.export_kernel_fpu_functions
+      kernelPatches.bug-null-pointer-dereference
     ];
   };
 
