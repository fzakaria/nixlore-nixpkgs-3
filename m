From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: enable intel_pstate
Date: Tue, 06 Jan 2015 00:14:58 +0000
Message-ID: <5594.patch.e9d868de6315@nixpkgs.nixlore.dev>
In-Reply-To: <5594@nixpkgs.nixlore.dev>
References: <5594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5594/commits/e9d868de631597a82b28927fb89ba7c2dfa52def
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 48493044065c..ef061459191e 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -7,6 +7,9 @@ with stdenv.lib;
   DEBUG_KERNEL y
   PM_ADVANCED_DEBUG y
   PM_RUNTIME y
+  ${optionalString (versionAtLeast version "3.10") ''
+    X86_INTEL_PSTATE y
+  ''}
   TIMER_STATS y
   ${optionalString (versionOlder version "3.10") ''
     USB_SUSPEND y
