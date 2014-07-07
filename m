From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: Remove bash-ism in setup-hook.sh
Date: Mon, 07 Jul 2014 13:14:58 +0000
Message-ID: <3204.patch.4e454ae7d078@nixpkgs.nixlore.dev>
In-Reply-To: <3204@nixpkgs.nixlore.dev>
References: <3204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3204/commits/4e454ae7d0783e4efb0bb599389005b23f756fc8
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes the following error message:

    ...cmake.../nix-support/setup-hook: line 50: [: -v: unary operator expected

We only want to set `configurePhase` if it hasn't been set before. A user could
wish to specify an empty configure phase by setting `configurePhase=""`.  So, a
test for _empty_ is insufficient.

Bash offers `[[ -v` for that purpose.  However, this only works in the double
brackets `[[`, and it only works in bash.

In the classic bourne shell we can use parameter substitutions for this
purpose. `${parameter=default}` will assign `default` to the variable
`parameter` if and only if `parameter` has not been set before.
---
 pkgs/development/tools/build-managers/cmake/setup-hook.sh | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index abc0b070a764..2ecd39cc5610 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -47,9 +47,10 @@ cmakeConfigurePhase() {
     eval "$postConfigure"
 }
 
-if [ -z "$dontUseCmakeConfigure" -a ! -v configurePhase ]; then
-    configurePhase=cmakeConfigurePhase
-fi
+# Set `configurePhase` to `cmakeConfigurePhase`
+# if `dontUseCmakeConfigure` is empty, and `configurePhase` is unset.
+# Note, that _unset_ is not the same as _empty_!
+[ -z "$dontUseCmakeConfigure" ] && : ${configurePhase=cmakeConfigurePhase}
 
 if [ -n "$crossConfig" ]; then
     crossEnvHooks+=(addCMakeParams)
