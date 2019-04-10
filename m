From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: kernel: Add kernels with rt patchset
Date: Wed, 10 Apr 2019 14:10:29 +0000
Message-ID: <59268.patch.f780431465d2@nixpkgs.nixlore.dev>
In-Reply-To: <59268@nixpkgs.nixlore.dev>
References: <59268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59268/commits/f780431465d24c1fb22bc1284724d80639dc20b9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds kernels with the "realtime" patchset.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/os-specific/linux/kernel/linux-rt.nix | 70 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-rt.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-rt.nix b/pkgs/os-specific/linux/kernel/linux-rt.nix
new file mode 100644
index 000000000000..044f0db56e29
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-rt.nix
@@ -0,0 +1,70 @@
+{ fetchurl
+, linux_4_4
+, linux_4_9
+, linux_4_14
+, linux_4_19
+, linux_5_0
+}:
+
+#
+# rt kernels
+# ==========
+#
+# Here are the linux kernels with the realtime patchset applied.
+# What we do here is overriding the "original" kernel by replacing the
+# sources with the sources of the realtime-kernel git tree .tar.gz exports.
+# Because of this, we also get the patches applied in the all-packages.nix
+# file automatically.
+#
+# Howto Update
+# ------------
+#
+# For updating an expression here, go to
+#
+#   https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git/
+#
+# and find the latest kernel .tar.gz files, then update the version and sha256
+# in the expression below.
+#
+
+let
+  rtKernel = { origKernel, version,  sha256 } @ args:
+  origKernel.overrideAttrs (o: rec {
+    version = args.version;
+    src = fetchurl {
+      sha256 = args.sha256;
+      url = "https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git/snapshot/linux-stable-rt-${args.version}.tar.gz";
+    };
+  });
+in
+{
+  linux_4_4_rt = rtKernel {
+    origKernel = linux_4_4;
+    version = "4.4.177-rt179";
+    sha256 = "16fmaww65n194pm9qd1ld17d4w84m10krbd1dyxjmlcn5cf9mq75";
+  };
+
+  linux_4_9_rt = rtKernel {
+    origKernel = linux_4_9;
+    version = "4.9.146-rt125";
+    sha256 = "1j2zsf4a72c1k98bhsiiw0fhg3sazaixgbrw076fn2fgwgqh1sjb";
+  };
+
+  linux_4_14_rt = rtKernel {
+    origKernel = linux_4_14;
+    version = "4.14.109-rt57";
+    sha256 = "17la2fb06swyvdm5x7005c7hk13n8s5hbvqfxb2dzlx3gzf1sj4q";
+  };
+
+  linux_4_19_rt = rtKernel {
+    origKernel = linux_4_19;
+    version = "4.19.31-rt18";
+    sha256 = "0a40bhrc803ngsr0qy4r9igk9sal2r2sqk47y68q8nhrf4z1nzbw";
+  };
+
+  linux_5_0_rt = rtKernel {
+    origKernel = linux_5_0;
+    version = "5.0.3-rt1";
+    sha256 = "0k21xqzhg1281661gqc0r35as1av8nf0f0f6zsvm1fw5lxgb0fkh";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8653dfc594b6..9d6d56b6b1b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14846,6 +14846,8 @@ in
       ];
   };
 
+  linux_rt = callPackage ../os-specific/linux/kernel/linux-rt.nix {};
+
   linux_4_9 = callPackage ../os-specific/linux/kernel/linux-4.9.nix {
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
