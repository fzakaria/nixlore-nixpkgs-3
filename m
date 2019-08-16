From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bazel: shebang-test: Test for all `bin/env ...`
Date: Fri, 16 Aug 2019 15:02:45 +0000
Message-ID: <66723.patch.1987d860070d@nixpkgs.nixlore.dev>
In-Reply-To: <66723@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723/commits/1987d860070dfda0f6f6f877eb1d7b72fb985aa6
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fail on any form of `bin/env ...` shebang.
---
 pkgs/development/tools/build-managers/bazel/shebang-test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/shebang-test.nix b/pkgs/development/tools/build-managers/bazel/shebang-test.nix
index 8610b036f2cc..fd94f97a7659 100644
--- a/pkgs/development/tools/build-managers/bazel/shebang-test.nix
+++ b/pkgs/development/tools/build-managers/bazel/shebang-test.nix
@@ -25,7 +25,7 @@ let
       check_shebangs() {
         local dir="$1"
         { grep -Re '#!/usr/bin' $dir && FAIL=1; } || true
-        { grep -Re '#![^[:space:]]*/bin/env python' $dir && FAIL=1; } || true
+        { grep -Re '#![^[:space:]]*/bin/env' $dir && FAIL=1; } || true
       }
       BAZEL_EXTRACTED=${extracted bazel}/install
       check_shebangs $BAZEL_EXTRACTED
