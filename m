From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Switch to schedutil governor
Date: Thu, 21 Jun 2018 15:05:43 +0000
Message-ID: <42330.patch.fb5a33b7f347@nixpkgs.nixlore.dev>
In-Reply-To: <42330@nixpkgs.nixlore.dev>
References: <42330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330/commits/fb5a33b7f347444ef00d78b4816d03adfd65d739
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 93732f1c6f84..cc1a5cd37470 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -75,6 +75,11 @@ with stdenv.lib;
   ''}
   INTEL_IDLE y
   CPU_FREQ_DEFAULT_GOV_PERFORMANCE y
+  ${optionalString (versionAtLeast version "4.9") ''
+    CPU_FREQ_GOV_SCHEDUTIL y
+    CPU_FREQ_DEFAULT_GOV_SCHEDUTIL y
+    CPU_FREQ_DEFAULT_GOV_PERFORMANCE n
+  ''}
   ${optionalString (versionOlder version "3.10") ''
     USB_SUSPEND y
   ''}
