From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] stdenv: rewrite hardening from bash to nix
Date: Thu, 13 Oct 2016 12:51:03 +0000
Message-ID: <19512.patch.eedf427676b1@nixpkgs.nixlore.dev>
In-Reply-To: <19512@nixpkgs.nixlore.dev>
References: <19512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19512/commits/eedf427676b19a0209f350f63b2a9e9c2dcc7a2a
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic is now done in nix. This adds the benefit that hardening is
now more lazy. Previously a change to add-hardening.sh caused a full
rebuild.
---
 .../build-support/cc-wrapper/add-hardening.sh | 59 -------------------
 pkgs/build-support/cc-wrapper/cc-wrapper.sh   |  1 -
 pkgs/build-support/cc-wrapper/default.nix     |  1 -
 pkgs/build-support/cc-wrapper/ld-wrapper.sh   |  1 -
 pkgs/stdenv/generic/default.nix               |  6 ++
 pkgs/stdenv/generic/hardening.nix             | 43 ++++++++++++++
 6 files changed, 49 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/build-support/cc-wrapper/add-hardening.sh
 create mode 100644 pkgs/stdenv/generic/hardening.nix

diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
deleted file mode 100644
index b98833b3513b..000000000000
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ /dev/null
@@ -1,59 +0,0 @@
-hardeningFlags=(fortify stackprotector pic strictoverflow format relro bindnow)
-hardeningFlags+=("${hardeningEnable[@]}")
-hardeningCFlags=()
-hardeningLDFlags=()
-hardeningDisable=${hardeningDisable:-""}
-
-hardeningDisable+=" @hardening_unsupported_flags@"
-
-if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: Value of '$hardeningDisable': $hardeningDisable >&2; fi
-
-if [[ ! $hardeningDisable =~ "all" ]]; then
-  if [[ -n "$NIX_DEBUG" ]]; then echo 'HARDENING: Is active (not completely disabled with "all" flag)' >&2; fi
-  for flag in "${hardeningFlags[@]}"
-  do
-    if [[ ! "${hardeningDisable}" =~ "$flag" ]]; then
-      case $flag in
-        fortify)
-          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling fortify >&2; fi
-          hardeningCFlags+=('-O2' '-D_FORTIFY_SOURCE=2')
-          ;;
-        stackprotector)
-          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling stackprotector >&2; fi
-          hardeningCFlags+=('-fstack-protector-strong' '--param ssp-buffer-size=4')
-          ;;
-        pie)
-          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling CFlags -fPIE >&2; fi
-          hardeningCFlags+=('-fPIE')
-          if [[ ! ("$*" =~ " -shared " || "$*" =~ " -static ") ]]; then
-            if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling LDFlags -pie >&2; fi
-            hardeningLDFlags+=('-pie')
-          fi
-          ;;
-        pic)
-          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling pic >&2; fi
-          hardeningCFlags+=('-fPIC')
-          ;;
-        strictoverflow)
-          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling strictoverflow >&2; fi
-          hardeningCFlags+=('-fno-strict-overflow')
-          ;;
-        format)
-          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling format >&2; fi
-          hardeningCFlags+=('-Wformat' '-Wformat-security' '-Werror=format-security')
-          ;;
-        relro)
-          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling relro >&2; fi
-          hardeningLDFlags+=('-z' 'relro')
-          ;;
-        bindnow)
-          if [[ -n "$NIX_DEBUG" ]]; then echo HARDENING: enabling bindnow >&2; fi
-          hardeningLDFlags+=('-z' 'now')
-          ;;
-        *)
-          echo "Hardening flag unknown: $flag" >&2
-          ;;
-      esac
-    fi
-  done
-fi
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 03f068d8298e..44be6fc47ba4 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -117,7 +117,6 @@ if [[ "$isCpp" = 1 ]]; then
 fi
 
 LD=@ldPath@/ld
-source @out@/nix-support/add-hardening.sh
 
 # Add the flags for the C compiler proper.
 extraAfter=($NIX_CFLAGS_COMPILE ${hardeningCFlags[@]})
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 8a9bd3ecb4d5..21c7006343b3 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -260,7 +260,6 @@ stdenv.mkDerivation {
       fi
 
       substituteAll ${./add-flags.sh} $out/nix-support/add-flags.sh
-      substituteAll ${./add-hardening.sh} $out/nix-support/add-hardening.sh
       cp -p ${./utils.sh} $out/nix-support/utils.sh
     ''
     + extraBuildCommands;
diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
index 44d9a047936a..8b8fcc95a842 100644
--- a/pkgs/build-support/cc-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
@@ -48,7 +48,6 @@ if [ "$NIX_ENFORCE_PURITY" = 1 -a -n "$NIX_STORE" \
 fi
 
 LD=@prog@
-source @out@/nix-support/add-hardening.sh
 
 extra=(${hardeningLDFlags[@]})
 extraBefore=()
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 372fd3cfa526..44632abb43ff 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -114,6 +114,8 @@ let
     , __propagatedImpureHostDeps ? []
     , sandboxProfile ? ""
     , propagatedSandboxProfile ? ""
+    , hardeningEnable ? [ "fortify" "stackprotector" "pic" "strictoverflow" "format" "relro" "bindnow" ]
+    , hardeningDisable ? [ ]
     , ... } @ attrs:
     let
       pos' =
@@ -203,6 +205,10 @@ let
           system = result.system;
           userHook = config.stdenv.userHook or null;
           __ignoreNulls = true;
+          inherit (import ./hardening.nix {
+            inherit lib;
+            inherit hardeningEnable hardeningDisable;
+          }) hardeningCFlags hardeningLDFlags;
 
           # Inputs built by the cross compiler.
           buildInputs = if crossConfig != null then buildInputs' else [];
diff --git a/pkgs/stdenv/generic/hardening.nix b/pkgs/stdenv/generic/hardening.nix
new file mode 100644
index 000000000000..e9cd554ebe77
--- /dev/null
+++ b/pkgs/stdenv/generic/hardening.nix
@@ -0,0 +1,43 @@
+{ lib, hardeningEnable, hardeningDisable }:
+let
+inherit (builtins) filter map elem;
+inherit (lib) getAttr concatMap flip;
+
+# mapping from nixpkgs hardening flags to their compiler / linker meanings
+hardeningFlagMap = {
+  bindnow = {
+    LD = [ "-z" "now" ];
+  };
+  format = {
+    C = [ "-Wformat" "-Wformat-security" "-Werror=format-security" ];
+  };
+  fortify = {
+    C = [ "-O2" "-D_FORTIFY_SOURCE=2" ];
+  };
+  pie = {
+    C = [ "-fPIE" ];
+    LD = [ "-pie" ];
+  };
+  pic = {
+    C = [ "-fPIC" ];
+  };
+  relro = {
+    LD = [ "-z" "relro" ];
+  };
+  stackprotector = {
+    C = [ "-fstack-protector-strong" "--param ssp-buffer-size=4" ];
+  };
+  strictoverflow = {
+    C = [ "-fno-strict-overflow" ];
+  };
+};
+
+# filter out disabled flags
+enabledFlags = filter (x: ! elem x hardeningDisable) hardeningEnable;
+
+enabledFlagsMap = map (flip getAttr hardeningFlagMap) enabledFlags;
+
+in {
+  hardeningCFlags = concatMap (x: x.C or []) enabledFlagsMap;
+  hardeningLDFlags = concatMap (x: x.LD or []) enabledFlagsMap;
+}
