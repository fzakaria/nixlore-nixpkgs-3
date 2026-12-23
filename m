From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coreutils: Add two tests which seems to be fixed upstream
Date: Wed, 23 Dec 2026 22:24:58 +0000
Message-ID: <606672.patch.fa7fc9e1b207@nixpkgs.nixlore.dev>
In-Reply-To: <606672@nixpkgs.nixlore.dev>
References: <606672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606672/commits/fa7fc9e1b2071af9a0fbce493722b26054af9351
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/coreutils/coreutils/commit/9fa36bd047890d3f9f9316d8456ab3abff654c24
seems to fix that issue. I don't have ZFS on my /nix so it'd be nice if
someone else could test this.

pixelb also mentioned that
https://github.com/coreutils/coreutils/commit/82319a7b5 should fix the
du test.
---
 pkgs/by-name/co/coreutils/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
index 9932ce0ec6cd..1a1739acc7ac 100644
--- a/pkgs/by-name/co/coreutils/package.nix
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -108,10 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
     # intermittent failures on builders, unknown reason
     sed '2i echo Skipping du basic test && exit 77' -i ./tests/du/basic.sh
 
-    # flaky on some filesystems due to non-deterministic disk usage
-    sed '2i echo Skipping du deref test && exit 77' -i ./tests/du/deref.sh
-    sed '2i echo Skipping du inacc-dir test && exit 77' -i ./tests/du/inacc-dir.sh
-
     # fails when syscalls related to acl not being available, e.g. in sandboxed environment
     sed '2i echo Skipping ls -al with acl test && exit 77' -i ./tests/ls/acl.sh
   ''
