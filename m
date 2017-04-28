From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: disable vsyscalls by default
Date: Fri, 28 Apr 2017 15:27:17 +0000
Message-ID: <25289.patch.caabfa54db9e@nixpkgs.nixlore.dev>
In-Reply-To: <25289@nixpkgs.nixlore.dev>
References: <25289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25289/commits/caabfa54db9ec17eaf25dc016d206215984f2c74
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the CONFIG_LEGACY_VSYSCALL_NONE description:

   There will be no vsyscall mapping at all. This will eliminate any risk of
   ASLR bypass due to the vsyscall fixed address mapping. Attempts to use the
   vsyscalls will be reported to dmesg, so that either old or malicious
   userspace programs can be identified.

Users that rely on the old behavior can enable it at boot time via
`boot.kernelParams = [ "vsyscall=emulate" ]` (or `native` for the bold).

This change is on the paranoid side, as `vsyscall=emulate` is intended to
be safe in the sense that an attacker shouldn't be able to benefit from
knowing the address mapping ahead of time.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 2c4dbc7d20fa..0bf91e1fb794 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -334,6 +334,9 @@ with stdenv.lib;
   ${optionalString (versionAtLeast version "3.12") ''
     USER_NS y # Support for user namespaces
   ''}
+  ${optionalString (versionAtLeast version "4.4") ''
+    LEGACY_VSYSCALL_NONE y # Eliminate ASLR bypass due to vsyscall fixed address mapping
+  ''}
 
   # AppArmor support
   SECURITY_APPARMOR y
