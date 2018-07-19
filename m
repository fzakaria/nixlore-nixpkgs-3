From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {cc,bintools}-wrapper: handle $out/nix-support/skip-flags
Date: Thu, 19 Jul 2018 15:19:38 +0000
Message-ID: <43818.patch.e9e989113d58@nixpkgs.nixlore.dev>
In-Reply-To: <43818@nixpkgs.nixlore.dev>
References: <43818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43818/commits/e9e989113d588f31941f14b3ee7b189e99e49101
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new flag that is checked to prevent the wrappers from adding
CFLAGS & LDFLAGS. It should be used sparingly but in the case of
Haskell packages, it is necessary to avoid hitting ARG_MAX limits.
Haskell has its own way of handling deps which is done in
generic-builder.nix. Skipping the {C,LD}FLAGS is a harmless way to
reduce ARG_MAX.

Related to PR #43713.

/cc @angerman @ericson2314 @peti
---
 pkgs/build-support/bintools-wrapper/setup-hook.sh    | 9 +++++++++
 pkgs/build-support/cc-wrapper/setup-hook.sh          | 9 +++++++++
 pkgs/development/haskell-modules/generic-builder.nix | 7 +++++++
 3 files changed, 25 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 025f6aa6e7aa..17e8c5732a85 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -11,6 +11,15 @@ set -u
 [[ -z ${strictDeps-} ]] || (( "$hostOffset" < 0 )) || return 0
 
 bintoolsWrapper_addLDVars () {
+    # If a package has this file, we will not add any flags
+    # automatically. This is needed to fix the ARG_MAX issue in
+    # Haskell packages where many unused Haskell LDFLAGS are added.
+    # This causes some packages with large dependency graphs to hit
+    # the ARG_MAX threshold on macOS (and even Linux!)
+    if [[ -f "$1/nix-support/skip-flags" ]]; then
+        return
+    fi
+
     # See ../setup-hooks/role.bash
     local role_post role_pre
     getHostRoleEnvHook
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 28060de74118..83d410f3295e 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -66,6 +66,15 @@ set -u
 # over no state, and there's no @-substitutions within, so any redefined
 # function is guaranteed to be exactly the same.
 ccWrapper_addCVars () {
+    # If a package has this file, we will not add any flags
+    # automatically. This is needed to fix the ARG_MAX issue in
+    # Haskell packages where many unused Haskell LDFLAGS are added.
+    # This causes some packages with large dependency graphs to hit
+    # the ARG_MAX threshold on macOS (and even Linux!)
+    if [[ -f "$1/nix-support/skip-flags" ]]; then
+        return
+    fi
+
     # See ../setup-hooks/role.bash
     local role_post role_pre
     getHostRoleEnvHook
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 80274f515c52..e7496afc40a5 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -422,6 +422,13 @@ stdenv.mkDerivation ({
     ''}
     ${optionalString enableSeparateDataOutput "mkdir -p $data"}
 
+    # Try to prevent hitting ARG_MAX
+    # skip-flags tells the wrappers to skip adding the LDFLAGS &
+    # CFLAGS automatically. This is unused in Haskell packages where
+    # dependencies are handled right here in the generic builder.
+    mkdir -p $out/nix-support
+    echo > $out/nix-support/skip-flags
+
     runHook postInstall
   '';
 
