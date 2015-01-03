From: "Daniel Bergey" <bergey@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Allow customizing PS1 in myEnvFun
Date: Sat, 03 Jan 2015 20:51:52 +0000
Message-ID: <5562.patch.2c59be81d420@nixpkgs.nixlore.dev>
In-Reply-To: <5562@nixpkgs.nixlore.dev>
References: <5562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5562/commits/2c59be81d420ede254bc817f9735b1c0a8959978
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new argument ps1 to myEnvFun, which becomes the value of PS1 in
the subshell.  The default value of ps1 is the same as the hardcoded
value prior to this commit.

closes https://github.com/NixOS/nixpkgs/issues/5153
---
 pkgs/misc/my-env/default.nix | 25 ++++++++++++++++++++-----
 pkgs/misc/my-env/loadenv.sh  |  2 +-
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index b9b29cdabe3b..f25103fed5fd 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -11,9 +11,9 @@
     };
   }
 
-  # Then you can install it by:  
+  # Then you can install it by:
   #  $ nix-env -i env-sdl
-  # And you can load it simply calling:  
+  # And you can load it simply calling:
   #  $ load-env-sdl
   # and this will update your env vars to have 'make' and 'gcc' finding the SDL
   # headers and libs.
@@ -28,7 +28,7 @@
     let complicatedMyEnv = { name, buildInputs ? [], cTags ? [], extraCmds ? ""}:
             pkgs.myEnvFun {
               inherit name;
-            buildInputs = buildInputs 
+            buildInputs = buildInputs
                   ++ map (x : sourceWithTagsDerivation
                     ( (addCTaggingInfo x ).passthru.sourceWithTags ) ) cTags;
             extraCmds = ''
@@ -54,10 +54,24 @@
   # The result using that command should be:
   #  env-nix loaded
   and show you a shell with a prefixed prompt.
-*/
+
+  # The prompt of the new shell can be defined by setting ps1 in the
+  # arguments to myEnvFun.  The default value is
+  # ps1 = "\\\\n\${NIX_MYENV_NAME}:[\\\\u@\\\\h:\\\\w] $ "
+  # Note that 4 backslashes are needed to pass an escape which is recognized in
+  # PS1, and that the environment name is available in the shell variable
+  # $NIX_MYENV_NAME.
+
+ */
 
 { mkDerivation, substituteAll, pkgs }:
     { stdenv ? pkgs.stdenv, name, buildInputs ? []
+    # "\n$\{NIX_MYENV_NAME\}:[\u@\h:\w]\$ "
+    , ps1 ? "\\\\n\${NIX_MYENV_NAME}:[\\\\u@\\\\h:\\\\w] $ "
+        # , ps1 ? ''
+    #     test: \\$
+    #   ''
+      # ''${NIX_MYENV_NAME}:[\\u@\\h:\\w] $''
     , propagatedBuildInputs ? [], gcc ? stdenv.cc, cTags ? [], extraCmds ? ""
     , cleanupCmds ? "", shell ? "${pkgs.bashInteractive}/bin/bash --norc"}:
 
@@ -148,7 +162,8 @@ mkDerivation {
 
     mkdir -p $out/bin
     sed -e 's,@shell@,${shell},' -e s,@myenvpath@,$out/dev-envs/${name}, \
-      -e 's,@name@,${name},' ${./loadenv.sh} > $out/bin/load-env-${name}
+      -e 's,@name@,${name},' -e 's,@ps1@,${ps1},' ${./loadenv.sh} \
+      > $out/bin/load-env-${name}
     chmod +x $out/bin/load-env-${name}
   '';
 }
diff --git a/pkgs/misc/my-env/loadenv.sh b/pkgs/misc/my-env/loadenv.sh
index 2a990e8685c3..24febbeee82c 100644
--- a/pkgs/misc/my-env/loadenv.sh
+++ b/pkgs/misc/my-env/loadenv.sh
@@ -7,8 +7,8 @@ OLD_ftp_proxy="$http_proxy"
 source @myenvpath@
 
 PATH="$PATH:$OLDPATH"
-export PS1="\n@name@:[\u@\h:\w]\$ "
 export NIX_MYENV_NAME="@name@"
+export PS1="@ps1@"
 export buildInputs
 export NIX_STRIP_DEBUG=0
 export TZ="$OLDTZ"
