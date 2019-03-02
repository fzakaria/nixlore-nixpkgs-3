From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stack-hook: deduplicate better
Date: Sat, 02 Mar 2019 07:24:29 +0000
Message-ID: <56661.patch.71f189f26f07@nixpkgs.nixlore.dev>
In-Reply-To: <56661@nixpkgs.nixlore.dev>
References: <56661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56661/commits/71f189f26f07bafb775132c9ef5c8e44a8375412
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to check for duplicates as it is now handled by setup.sh
deduplication. Also should use targetOffset here instead of hostOffset
because we are using stack-hook natively.
---
 pkgs/development/haskell-modules/stack-hook.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/stack-hook.sh b/pkgs/development/haskell-modules/stack-hook.sh
index d942662294c2..44c184a5624a 100644
--- a/pkgs/development/haskell-modules/stack-hook.sh
+++ b/pkgs/development/haskell-modules/stack-hook.sh
@@ -1,11 +1,11 @@
 addStackArgs () {
-  if [ -d "$1/lib" ] && [[ "$STACK_IN_NIX_EXTRA_ARGS" != *"--extra-lib-dirs=$1/lib"* ]]; then
+  if [ -n "$(echo $1/lib/lib*)" ]; then
     STACK_IN_NIX_EXTRA_ARGS+=" --extra-lib-dirs=$1/lib"
   fi
 
-  if [ -d "$1/include" ] && [[ "$STACK_IN_NIX_EXTRA_ARGS" != *"--extra-include-dirs=$1/include"* ]]; then
+  if [ -d "$1/include" ]; then
     STACK_IN_NIX_EXTRA_ARGS+=" --extra-include-dirs=$1/include"
   fi
 }
 
-addEnvHooks "$hostOffset" addStackArgs
+addEnvHooks "$targetOffset" addStackArgs
