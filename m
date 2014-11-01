From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: set nx bit on module ro segments.
Date: Sat, 01 Nov 2014 00:15:07 +0000
Message-ID: <4757.patch.377120aa8409@nixpkgs.nixlore.dev>
In-Reply-To: <4757@nixpkgs.nixlore.dev>
References: <4757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4757/commits/377120aa84094850a4da34d58505dcc5bf1009f0
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0cb305551b64..2e9482e7cb50 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -176,6 +176,9 @@ with stdenv.lib;
   CIFS_POSIX y
   CIFS_FSCACHE y
 
+  # Runtime testing
+  DEBUG_SET_MODULE_RONX? y # Detect writes to read-only module pages
+
   # Security related features.
   STRICT_DEVMEM y # Filter access to /dev/mem
   SECURITY_SELINUX_BOOTPARAM_VALUE 0 # Disable SELinux by default
