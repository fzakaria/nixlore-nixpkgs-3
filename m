From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xfstests: 2026.09.22 -> 2026.11.10
Date: Tue, 15 Dec 2026 16:21:21 +0000
Message-ID: <602837.patch.181b5d22374a@nixpkgs.nixlore.dev>
In-Reply-To: <602837@nixpkgs.nixlore.dev>
References: <602837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602837/commits/181b5d22374a605f32bf91360485566022d4f852
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfstests/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index fcf0625f7fa3..10a12d138dac 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -10,7 +10,6 @@
   coreutils,
   e2fsprogs,
   fetchzip,
-  fetchpatch,
   fio,
   gawk,
   keyutils,
@@ -39,21 +38,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfstests";
-  version = "2026.09.22";
+  version = "2026.11.10";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/snapshot/xfstests-dev-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-2gh5P7Fcw3LeqvUgOXpfq+vD/agbfWEN0I3QsSIZsJ8=";
+    hash = "sha256-gp2GUoLOqjOp4xwwiuAO7HJxuTrTGgLQZSEluinbNzE=";
   };
 
-  patches = [
-    # fix build w/ glibc-2.44
-    (fetchpatch {
-      url = "https://lore.kernel.org/fstests/20260813150846.280498-1-zlang@kernel.org/raw";
-      hash = "sha256-NOPMo0cdKKoPMwG53BdTe+G+vDXb+2ICGYFRs4g+edQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoconf
     automake
