From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux: avoid failure with no modules
Date: Wed, 23 Dec 2026 13:05:39 +0000
Message-ID: <606403.patch.6a03a4617a4c@nixpkgs.nixlore.dev>
In-Reply-To: <606403@nixpkgs.nixlore.dev>
References: <606403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606403/commits/6a03a4617a4c6f33fd84924459140f6f81d0a964
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite disabling modules, `buildLinux` still runs module specific
code in the install phase, causing builds of kernel which truly have
no modules to fail. This commit fixes the issue.

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/os-specific/linux/kernel/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index bb0604fe95cb..8360ae01c2b3 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -150,7 +150,7 @@ lib.makeOverridable (
       }
       // config_;
 
-    isModular = config.isYes "MODULES";
+    isModular = config.isYes "CONFIG_MODULES";
     withRust = config.isYes "RUST";
 
     # Dependencies that are required to build kernel modules
