From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kernel config: support overwriting memory on free
Date: Wed, 07 Dec 2016 06:07:29 +0000
Message-ID: <20965.patch.4410251d7f6c@nixpkgs.nixlore.dev>
In-Reply-To: <20965@nixpkgs.nixlore.dev>
References: <20965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20965/commits/4410251d7f6cd41d447970ee9a103745c0e739ca
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Booting with page_poison=1 causes memory pages to be overwritten on
free, mitigating the risk of data leaks on re-use.

Probably a significant performance hit on many workloads but it is
opt-in.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3f1cd36e560c..0c352efdd02e 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -306,6 +306,11 @@ with stdenv.lib;
   ${optionalString (versionAtLeast version "4.8") ''
     HARDENED_USERCOPY y # Check kernel objects copied to/from user space
   ''}
+  ${optionalString (versionAtLeast version "4.8") ''
+    PAGE_POISONING y # Overwrite on free iff page_poison=1
+    PAGE_POISONING_NO_SANITY y
+    PAGE_POISONING_ZERO y
+  ''}
 
   # AppArmor support
   SECURITY_APPARMOR y
