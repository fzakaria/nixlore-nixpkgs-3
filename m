From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coreutils: Add a test which seems to be fixed upstream
Date: Wed, 23 Dec 2026 22:24:58 +0000
Message-ID: <606672.patch.5cc979763572@nixpkgs.nixlore.dev>
In-Reply-To: <606672@nixpkgs.nixlore.dev>
References: <606672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606672/commits/5cc979763572dd131e43cf53a17fdbbdcb58a45e
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/coreutils/coreutils/commit/9fa36bd047890d3f9f9316d8456ab3abff654c24
seems to fix that issue. I don't have ZFS on my /nix so it'd be nice if
someone else could test this
---
 pkgs/by-name/co/coreutils/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
index 9932ce0ec6cd..b4a928a6fcde 100644
--- a/pkgs/by-name/co/coreutils/package.nix
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # flaky on some filesystems due to non-deterministic disk usage
     sed '2i echo Skipping du deref test && exit 77' -i ./tests/du/deref.sh
-    sed '2i echo Skipping du inacc-dir test && exit 77' -i ./tests/du/inacc-dir.sh
 
     # fails when syscalls related to acl not being available, e.g. in sandboxed environment
     sed '2i echo Skipping ls -al with acl test && exit 77' -i ./tests/ls/acl.sh
