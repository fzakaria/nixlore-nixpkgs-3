From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kernel config: enable hardened usercopy
Date: Wed, 07 Dec 2016 06:07:28 +0000
Message-ID: <20965.patch.0714a7c264c0@nixpkgs.nixlore.dev>
In-Reply-To: <20965@nixpkgs.nixlore.dev>
References: <20965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20965/commits/0714a7c264c0ad2ff40b87e90aa95290c3813477
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A port of PAX_USERCOPY.  Adds various checks to validate kernel objects
copied to/from userspace, reducing the risk of out-of-bounds access to
kernel memory [1].

[1]: https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=f5509cc18daa7f82bcc553be70df2117c8eedc16
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 2ae714ea089f..3f1cd36e560c 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -303,6 +303,9 @@ with stdenv.lib;
   ${optionalString (versionAtLeast version "3.12") ''
     USER_NS y # Support for user namespaces
   ''}
+  ${optionalString (versionAtLeast version "4.8") ''
+    HARDENED_USERCOPY y # Check kernel objects copied to/from user space
+  ''}
 
   # AppArmor support
   SECURITY_APPARMOR y
