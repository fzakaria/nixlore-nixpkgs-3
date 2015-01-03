From: "Daniel Bergey" <bergey@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inline shell script into myEnvFun derivation
Date: Sat, 03 Jan 2015 20:51:53 +0000
Message-ID: <5562.patch.d1d64591c848@nixpkgs.nixlore.dev>
In-Reply-To: <5562@nixpkgs.nixlore.dev>
References: <5562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5562/commits/d1d64591c848de7ff71a7bbea5e80325d2d27deb
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not strictly necessary, but makes the backslash escapes in the
ps1 argument less onerous.  The old version used sed to insert Nix
variables into the shell script, which necessitated quadruple
backslashes in ps1.
---
 pkgs/misc/my-env/default.nix | 39 ++++++++++++++++++++++++++----------
 pkgs/misc/my-env/loadenv.sh  | 23 ---------------------
 2 files changed, 28 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/misc/my-env/loadenv.sh

diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index f25103fed5fd..292aa2da47ce 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -57,8 +57,8 @@
 
   # The prompt of the new shell can be defined by setting ps1 in the
   # arguments to myEnvFun.  The default value is
-  # ps1 = "\\\\n\${NIX_MYENV_NAME}:[\\\\u@\\\\h:\\\\w] $ "
-  # Note that 4 backslashes are needed to pass an escape which is recognized in
+  # ps1 = "\\n\\$NIX_MYENV_NAME:[\\u@\\h:\\w] $ "
+  # Note that 2 backslashes are needed to pass an escape which is recognized in
   # PS1, and that the environment name is available in the shell variable
   # $NIX_MYENV_NAME.
 
@@ -66,12 +66,7 @@
 
 { mkDerivation, substituteAll, pkgs }:
     { stdenv ? pkgs.stdenv, name, buildInputs ? []
-    # "\n$\{NIX_MYENV_NAME\}:[\u@\h:\w]\$ "
-    , ps1 ? "\\\\n\${NIX_MYENV_NAME}:[\\\\u@\\\\h:\\\\w] $ "
-        # , ps1 ? ''
-    #     test: \\$
-    #   ''
-      # ''${NIX_MYENV_NAME}:[\\u@\\h:\\w] $''
+    , ps1 ? "\\n\\$NIX_MYENV_NAME:[\\u@\\h:\\w] $ "
     , propagatedBuildInputs ? [], gcc ? stdenv.cc, cTags ? [], extraCmds ? ""
     , cleanupCmds ? "", shell ? "${pkgs.bashInteractive}/bin/bash --norc"}:
 
@@ -161,9 +156,31 @@ mkDerivation {
     EOF
 
     mkdir -p $out/bin
-    sed -e 's,@shell@,${shell},' -e s,@myenvpath@,$out/dev-envs/${name}, \
-      -e 's,@name@,${name},' -e 's,@ps1@,${ps1},' ${./loadenv.sh} \
-      > $out/bin/load-env-${name}
+    cat > $out/bin/load-env-${name} <<EOF
+    #!/bin/sh
+
+    OLDPATH="\$PATH"
+    OLDTZ="\$TZ"
+    OLD_http_proxy="\$http_proxy"
+    OLD_ftp_proxy="\$http_proxy"
+    source $out/dev-envs/${name}
+
+    PATH="\$PATH:\$OLDPATH"
+    export NIX_MYENV_NAME="${name}"
+    export PS1="${ps1}"
+    export buildInputs
+    export NIX_STRIP_DEBUG=0
+    export TZ="\$OLDTZ"
+    export http_proxy="\$OLD_http_proxy"
+    export ftp_proxy="\$OLD_ftp_proxy"
+
+    if test $# -gt 0; then
+        exec "\$@"
+    else
+        exec ${shell}
+    fi
+    EOF
+
     chmod +x $out/bin/load-env-${name}
   '';
 }
diff --git a/pkgs/misc/my-env/loadenv.sh b/pkgs/misc/my-env/loadenv.sh
deleted file mode 100644
index 24febbeee82c..000000000000
--- a/pkgs/misc/my-env/loadenv.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/bin/sh
-
-OLDPATH="$PATH"
-OLDTZ="$TZ"
-OLD_http_proxy="$http_proxy"
-OLD_ftp_proxy="$http_proxy"
-source @myenvpath@
-
-PATH="$PATH:$OLDPATH"
-export NIX_MYENV_NAME="@name@"
-export PS1="@ps1@"
-export buildInputs
-export NIX_STRIP_DEBUG=0
-export TZ="$OLDTZ"
-export http_proxy="$OLD_http_proxy"
-export ftp_proxy="$OLD_ftp_proxy"
-
-if test $# -gt 0; then
-    exec "$@"
-else
-    exec @shell@
-fi
-
