From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] spl: fix evaluation after the parent commit
Date: Tue, 16 Aug 2016 22:19:35 +0000
Message-ID: <17783.patch.6fa9c125cb4f@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/6fa9c125cb4fd5d969ad61d11b2b25bc938b62b2
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't fully fix the tarball job.

(cherry picked from commit 4745341c69772de5ddfee1f68e7421ad9d772b82)
---
 pkgs/os-specific/linux/spl/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index fa4953be7f9e..bed1d517e56d 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -60,9 +60,10 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ jcumming wizeman wkennington ];
-    broken = kernel.features.grsecurity or
+    broken = buildKernel
+      && (kernel.features.grsecurity or
             # spl marked as broken until following patch is released
             # https://github.com/zfsonlinux/spl/commit/fdbc1ba99d1f4d3958189079eee9b6c957e0264b
-            (versionAtLeast  kernel.version "4.7");
+            (versionAtLeast  kernel.version "4.7"));
   };
 }
