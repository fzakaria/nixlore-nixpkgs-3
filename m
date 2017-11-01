From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] armv7l-linux: add a beagleboard.org platform variant.
Date: Wed, 01 Nov 2017 21:59:38 +0000
Message-ID: <31110.patch.6cd0c2a82c8d@nixpkgs.nixlore.dev>
In-Reply-To: <31110@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110/commits/6cd0c2a82c8d6bb7f1df43fa4a6c74cfa62c1b45
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 9ce697a1f7a9..8eca96dd8a74 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -480,6 +480,11 @@ rec {
     uboot = null;
   };
 
+  bb-org-beaglebone = beaglebone // {
+    name = "bb-org-beaglebone";
+    kernelBaseConfig = "bb.org_defconfig";
+  };
+
   armv7l-hf-multiplatform = {
     name = "armv7l-hf-multiplatform";
     kernelMajor = "2.6"; # Using "2.6" enables 2.6 kernel syscalls in glibc.
