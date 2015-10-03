From: =?utf-8?q?Juho_=C3=96stman?= <juho.ostman@kapsi.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchhg: fixed nix-prefetch-hg interpreter
Date: Sat, 03 Oct 2015 10:34:02 +0000
Message-ID: <10199.patch.e7a28447ea55@nixpkgs.nixlore.dev>
In-Reply-To: <10199@nixpkgs.nixlore.dev>
References: <10199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10199/commits/e7a28447ea55cd26161a6ead86fddfc8021acc33
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchhg/nix-prefetch-hg | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchhg/nix-prefetch-hg b/pkgs/build-support/fetchhg/nix-prefetch-hg
index a877b217125f..7143eecfe5c6 100755
--- a/pkgs/build-support/fetchhg/nix-prefetch-hg
+++ b/pkgs/build-support/fetchhg/nix-prefetch-hg
@@ -1,4 +1,5 @@
-#! /bin/sh -e
+#! /usr/bin/env bash
+set -e
 
 url=$1
 rev=$2
