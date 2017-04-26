From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fake-uname: init
Date: Wed, 26 Apr 2017 10:18:57 +0000
Message-ID: <25240.patch.6741306e830e@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240/commits/6741306e830e37fd94fe0fcabc96a984148b254f
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an implementation of the uname command that just returns
constant data. It should be compatible with coreutils uname.
---
 pkgs/build-support/fake-uname/default.nix   | 24 +++++++
 pkgs/build-support/fake-uname/fake-uname.sh | 76 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 102 insertions(+)
 create mode 100644 pkgs/build-support/fake-uname/default.nix
 create mode 100755 pkgs/build-support/fake-uname/fake-uname.sh

diff --git a/pkgs/build-support/fake-uname/default.nix b/pkgs/build-support/fake-uname/default.nix
new file mode 100644
index 000000000000..fb0377fdc169
--- /dev/null
+++ b/pkgs/build-support/fake-uname/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, bash }:
+
+let unameTuple = [
+    /* kernel-name */       "Linux"
+    /* node-name */         "localhost"
+    /* kernel-release */    "4.4.0-not-a-real-version"
+    /* kernel-version */    "#1 SMP PREEMPT Thu Jan  1 00:00:01 GMT 1970"
+    /* machine */           (builtins.head (lib.splitString "-" stdenv.system))
+    /* processor */         "unknown"
+    /* hardware-platform */ "unknown"
+    /* operating-system */  "GNU/Linux"
+  ];
+in
+
+stdenv.mkDerivation {
+  name = "fake-uname";
+  buildCommand = ''
+    mkdir -p $out/bin
+    substitute ${./fake-uname.sh} $out/bin/uname \
+      --subst-var-by shell "${bash}/bin/bash" \
+      --subst-var-by unameTuple '${lib.concatStringsSep " " (map (x: "\"${x}\"") unameTuple)}'
+    chmod a+x $out/bin/uname
+  '';
+}
diff --git a/pkgs/build-support/fake-uname/fake-uname.sh b/pkgs/build-support/fake-uname/fake-uname.sh
new file mode 100755
index 000000000000..f6ae1d82e8df
--- /dev/null
+++ b/pkgs/build-support/fake-uname/fake-uname.sh
@@ -0,0 +1,76 @@
+#!@shell@
+
+declare -a unameTuple
+unameTuple=(@unameTuple@)
+
+usage() {
+    echo "$0: a fake uname(1) implementation provided by nixpkgs. See 'man uname' for usage." >&2
+    exit 1
+}
+
+# Resolve long options first. Bash getopt is too lame.
+declare -a argv
+for opt in "$@"; do
+    case "$opt" in
+        --all)               opt=-a;;
+        --kernel-name)       opt=-s;;
+        --nodename)          opt=-n;;
+        --kernel-release)    opt=-r;;
+        --release)           opt=-r;;
+        --kernel-version)    opt=-v;;
+        --machine)           opt=-m;;
+        --processor)         opt=-p;;
+        --hardware-platform) opt=-i;;
+        --operating-system)  opt=-o;;
+    esac
+    argv+=("$opt")
+done
+
+set -- "${argv[@]}"
+
+allowedOpts=snrvmpioa
+mask=0
+while getopts "$allowedOpts" opt; do
+    case "$opt" in
+        \?)
+            usage
+            ;;
+        a)
+            # 'uname -a' prints all fields, except unknown ones. Matches coreutils uname behaviour.
+            mask=255
+            hideUnknown=1
+            ;;
+        *)
+            mask=$(( $mask | ( 1 << $(expr index $allowedOpts $opt) - 1 ) ))
+            ;;
+    esac
+done
+shift "$((OPTIND-1))"
+
+if [ $# -gt 0 ]; then
+    echo "$0: extra operand '$1'" >&2
+    usage
+fi
+
+# Just 'uname' is equivalent to 'uname -s'
+if [ "$mask" -eq 0 ]; then
+    mask=1
+fi
+
+first=1
+for (( i=0; i<${#unameTuple[@]}; i++ )); do
+    if ! (( mask & (1 <<  i) )); then
+        continue
+    fi
+    s=${unameTuple[$i]}
+    if [ -n "$hideUnknown" ] && [ "$s" = unknown ]; then
+        continue
+    fi
+
+    if [ -z "$first" ]; then
+        echo -n ' '
+    fi
+    first=
+    echo -n "$s"
+done
+echo
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3318f55a4af0..7edfe1dd0ccd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -114,6 +114,8 @@ with pkgs;
     vs = vs90wrapper;
   };
 
+  fake-uname = callPackage ../build-support/fake-uname { };
+
   fetchadc = callPackage ../build-support/fetchadc {
     adc_user = if config ? adc_user
       then config.adc_user
