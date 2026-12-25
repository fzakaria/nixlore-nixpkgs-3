From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sphinxHook: run @sphinxBuild@ in __sphinxRoot
Date: Fri, 25 Dec 2026 15:35:23 +0000
Message-ID: <607260.patch.27fd1bed2475@nixpkgs.nixlore.dev>
In-Reply-To: <607260@nixpkgs.nixlore.dev>
References: <607260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607260/commits/27fd1bed24753c0ab0abadb26bc4d5e07c32b02d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently these paths are assumed to be relative to conf.py.

In a subshell, change working directory to that location before running
@sphinxBuild@, and keep the output dir the same.

Fixes #607229
---
 pkgs/development/interpreters/python/hooks/sphinx-hook.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
index 37f48f72021b..cac305b69380 100644
--- a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
@@ -35,7 +35,8 @@ buildSphinxPhase() {
 
     for __builder in "${__sphinxBuilders[@]}"; do
         echo "Executing sphinx-build with ${__builder} builder"
-        @sphinxBuild@ -M "${__builder}" "${__sphinxRoot}" ".sphinx/${__builder}" -v
+        __pwd="${PWD}"
+        (cd "${__sphinxRoot}" && @sphinxBuild@ -M "${__builder}" . "${__pwd}/.sphinx/${__builder}" -v)
     done
 
     runHook postBuildSphinx
