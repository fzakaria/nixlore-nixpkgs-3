From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: doesn't depend on psutil
Date: Wed, 09 Dec 2026 18:42:59 +0000
Message-ID: <599967.patch.50a31a2119d7@nixpkgs.nixlore.dev>
In-Reply-To: <599967@nixpkgs.nixlore.dev>
References: <599967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599967/commits/50a31a2119d772573a6d683f4882011f77c762dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/llvm/default.nix    | 32 +------------------
 1 file changed, 1 insertion(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 1ee5a25137fd..43cefa5f3238 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -51,36 +51,6 @@ in
 
 stdenv.mkDerivation (
   finalAttrs:
-  let
-    # Ordinarily we would just the `doCheck` and `checkDeps` functionality
-    # `mkDerivation` gives us to manage our test dependencies (instead of breaking
-    # out `doCheck` as a package level attribute).
-    #
-    # Unfortunately `lit` does not forward `$PYTHONPATH` to children processes, in
-    # particular the children it uses to do feature detection.
-    #
-    # This means that python deps we add to `checkDeps` (which the python
-    # interpreter is made aware of via `$PYTHONPATH` – populated by the python
-    # setup hook) are not picked up by `lit` which causes it to skip tests.
-    #
-    # Adding `python3.withPackages (ps: [ ... ])` to `checkDeps` also doesn't work
-    # because this package is shadowed in `$PATH` by the regular `python3`
-    # package.
-    #
-    # So, we "manually" assemble one python derivation for the package to depend
-    # on, taking into account whether checks are enabled or not:
-    python =
-      if finalAttrs.finalPackage.doCheck && !isDarwinBootstrap then
-        # Note that we _explicitly_ ask for a python interpreter for our host
-        # platform here; the splicing that would ordinarily take care of this for
-        # us does not seem to work once we use `withPackages`.
-        let
-          checkDeps = ps: [ ps.psutil ];
-        in
-        pkgsBuildBuild.targetPackages.python3.withPackages checkDeps
-      else
-        python3;
-  in
   {
     pname = "llvm";
     inherit version;
@@ -259,7 +229,7 @@ stdenv.mkDerivation (
       # while this is not an autotools build, it still includes a config.guess
       # this is needed until scripts are updated to not use /usr/bin/uname on FreeBSD native
       updateAutotoolsGnuConfigScriptsHook
-      python
+      python3
       ninja
     ]
     ++ optionals enableManpages [
