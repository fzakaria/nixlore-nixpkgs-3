From: "timor" <timor.dd@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: accept arbitrary arguments, pass to runCommand
Date: Mon, 11 Feb 2019 15:23:39 +0000
Message-ID: <55567.patch.dbdcd9ca86ee@nixpkgs.nixlore.dev>
In-Reply-To: <55567@nixpkgs.nixlore.dev>
References: <55567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55567/commits/dbdcd9ca86ee827ba773204c01c102cb7b8f57b2
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, the attributes, which give more fine-grained control over the
resulting derivation don't have to be specified explicitly.
---
 pkgs/build-support/buildenv/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 41a1e67ef428..8fdf009e0af9 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -38,15 +38,14 @@ lib.makeOverridable
 
 , # Additional inputs. Handy e.g. if using makeWrapper in `postBuild`.
   buildInputs ? []
-
-, passthru ? {}
-, meta ? {}
-}:
+  # all remaining arguments are passed to runCommand { ... }
+, ...
+}@args:
 
 runCommand name
-  rec {
-    inherit manifest ignoreCollisions checkCollisionContents passthru
-            meta pathsToLink extraPrefix postBuild buildInputs;
+  (rec {
+    # inherit manifest ignoreCollisions checkCollisionContents passthru
+    #         meta pathsToLink extraPrefix postBuild buildInputs;
     pkgs = builtins.toJSON (map (drv: {
       paths =
         # First add the usual output(s): respect if user has chosen explicitly,
@@ -65,7 +64,7 @@ runCommand name
     preferLocalBuild = true;
     # XXX: The size is somewhat arbitrary
     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else null;
-  }
+  } // removeAttrs args [ "paths" "pathsToLink" "extraOutputsToInstall" "name" ])
   ''
     ${buildPackages.perl}/bin/perl -w ${./builder.pl}
     eval "$postBuild"
