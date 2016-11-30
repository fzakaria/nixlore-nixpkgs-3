From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: allow custom environment variables to be set
Date: Wed, 30 Nov 2016 20:47:42 +0000
Message-ID: <20822.patch.c82cfe4f87c1@nixpkgs.nixlore.dev>
In-Reply-To: <20822@nixpkgs.nixlore.dev>
References: <20822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20822/commits/c82cfe4f87c17046c37ea33c1ba3e8e865893577
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index dc05ec1678cb..9b5b7928c178 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -38,12 +38,15 @@
 , # Additional inputs. Handy e.g. if using makeWrapper in `postBuild`.
   buildInputs ? []
 
+# Other environment variables to set at build time.
+, environment ? {}
+
 , passthru ? {}
 , meta ? {}
 }:
 
 runCommand name
-  rec {
+  (environment // rec {
     inherit manifest ignoreCollisions checkCollisionContents passthru
             meta pathsToLink extraPrefix postBuild buildInputs;
     pkgs = builtins.toJSON (map (drv: {
@@ -54,17 +57,17 @@ runCommand name
         # aren't expected to have multiple outputs.
         (if drv.outputUnspecified or false
             && drv.meta.outputsToInstall or null != null
-          then map (outName: drv.${outName}) drv.meta.outputsToInstall
+          then map (outName: drv."${outName}") drv.meta.outputsToInstall
           else [ drv ])
         # Add any extra outputs specified by the caller of `buildEnv`.
         ++ lib.filter (p: p!=null)
-          (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall);
+          (builtins.map (outName: drv."${outName}" or null) extraOutputsToInstall);
       priority = drv.meta.priority or 5;
     }) paths);
     preferLocalBuild = true;
     # XXX: The size is somewhat arbitrary
     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else null;
-  }
+  })
   ''
     ${perl}/bin/perl -w ${./builder.pl}
     eval "$postBuild"
