From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] linuxPackages.spl: eval, 84d8ef6e2fc869b5405a9a2590d848283a48a10b
Date: Sun, 14 Jan 2018 00:00:49 +0000
Message-ID: <33844.patch.5f92542fac6f@nixpkgs.nixlore.dev>
In-Reply-To: <33844@nixpkgs.nixlore.dev>
References: <33844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33844/commits/5f92542fac6f45cd29d2851bca73c6234fe2a6bd
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f497999e869c41f6c08414a8dbddea489d377955)
---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3bee1cd6a05..aa18da07268e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12494,8 +12494,9 @@ with pkgs;
 
     sch_cake = callPackage ../os-specific/linux/sch_cake { };
 
-    inherit (callPackage ../os-specific/linux/spl { })
-      splStable splUnstable;
+    inherit (callPackage ../os-specific/linux/spl {
+      inherit kernel;
+    }) splStable splUnstable;
 
     spl = splStable;
 
