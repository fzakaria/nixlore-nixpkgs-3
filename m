From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskell-deps-hook: Init new setup hook for collecting haskell deps
Date: Wed, 03 Jan 2018 06:19:57 +0000
Message-ID: <33368.patch.7d0fd0ae25c1@nixpkgs.nixlore.dev>
In-Reply-To: <33368@nixpkgs.nixlore.dev>
References: <33368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33368/commits/7d0fd0ae25c1df1bdfa0dc8617ba4cd1cc37974b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/haskell-deps.bash             | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/haskell-deps.bash

diff --git a/pkgs/build-support/setup-hooks/haskell-deps.bash b/pkgs/build-support/setup-hooks/haskell-deps.bash
new file mode 100644
index 000000000000..5bedc4f2c102
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/haskell-deps.bash
@@ -0,0 +1,73 @@
+set -u
+
+(( "$hostOffset" < 0 )) || return 0
+
+function accum_haskell_deps () {
+    case $depHostOffset in
+        -1) local role='_FOR_BUILD' ;;
+        0)  local role='' ;;
+        1)  local role='_FOR_TARGET' ;;
+        *)  return -1 ;; # should already be caught
+    esac
+
+    local db="$1/lib/@ghcName@/package.conf.d"
+    if [[ -d "$db" ]]; then
+        eval "HS_PKG_DBS${role}"'+=("$db")'
+    else
+        if [ -d "$1/include" ]; then
+            eval "HS_FOREIGN_INCDIRS${role}"'+=("$1/include")'
+        fi
+        if [ -d "$1/lib" ]; then
+            eval "HS_FOREIGN_LIBDIRS${role}"'+=("$1/lib")'
+        fi
+    fi
+}
+
+
+function cabal_deps() {
+    local offset="$1"
+
+    case $offset in
+        -1) local role='_FOR_BUILD' ;;
+        0)  local role='' ;;
+        1)  local role='_FOR_TARGET' ;;
+        *)  return -1 ;; # should already be caught
+    esac
+
+    local db inc lib
+
+    local -na dbs="HS_PKG_DBS${role}"
+    local -na incs="HS_FOREIGN_INCDIRS${role}"
+    local -na libs="HS_FOREIGN_LIBDIRS${role}"
+
+    for db in "${dbs[@]}"; do
+        export CABAL_CONFIG${role}+=" --@pkgdbFlag@=$db"
+    done
+    for inc in "${incs[@]}"; do
+        export CABAL_CONFIG${role}+=" --extra-include-dirs=$inc"
+    done
+    for lib in "${libs[@]}"; do
+        export CABAL_CONFIG${role}+=" --extra-lib-dirs=$lib"
+    done
+}
+
+preHooks+=("cabal_deps $targetOffset")
+
+
+case $targetOffset in
+    -1) role='_FOR_BUILD' ;;
+    0)  role='' ;;
+    1)  role='_FOR_TARGET' ;;
+    *)  echo "cabal_add_deps: Error: used as improper sort of dependency" >2;
+        return 1 ;;
+esac
+
+addEnvHooks "$targetOffset" accum_haskell_deps
+
+declare -a HS_PKG_DBS${role}
+declare -a HS_FOREIGN_INCDIRS${role}
+declare -a HS_FOREIGN_LIBDIRS${role}
+
+declare CABAL_DEPS${role}
+
+unset role
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c19d9a8afc15..db00dfdfb76b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -286,6 +286,11 @@ with pkgs;
     inherit url;
   };
 
+  haskell-deps-hook = { ghcName, packageDbFlag }: {
+    name = "haskell-deps-hook";
+    substitutions = { inherit ghcName packageDbFlag; };
+  } ../build-support/setup-hooks/haskell-deps.bash;
+
   ld-is-cc-hook = makeSetupHook { name = "ld-is-cc-hook"; }
     ../build-support/setup-hooks/ld-is-cc-hook.sh;
 
