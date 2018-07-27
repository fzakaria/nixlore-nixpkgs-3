From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildenv.pl: restore old outputsToInstall behavior
Date: Fri, 27 Jul 2018 23:36:59 +0000
Message-ID: <44168.patch.23a454962bcb@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168/commits/23a454962bcbc2499e35271bae2d68735c2d4085
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This restores the behavior in buildEnv to before
ddf58a1e77dbfba570d06cb0006a1c9385a1698d, where outputsToInstall only
pointed to one output. ddf58a1e77dbfba570d06cb0006a1c9385a1698d
expanded this to include all outputs.

Installing all outputs is desired in ‘nix-env -iA’ where there is no
way to configure what is installed, but not so much in buildEnv where
it is possible to configure extraOutputsToInstall to add additional
outputs (this is already done in NixOS).
---
 pkgs/build-support/buildenv/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 41a1e67ef428..55d9285d4efc 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -49,13 +49,15 @@ runCommand name
             meta pathsToLink extraPrefix postBuild buildInputs;
     pkgs = builtins.toJSON (map (drv: {
       paths =
-        # First add the usual output(s): respect if user has chosen explicitly,
-        # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
-        # to exist in mkDerivation-created cases. The other cases (e.g. runCommand)
-        # aren't expected to have multiple outputs.
+        # First add the usual output(s): respect if user has chosen
+        # explicitly, and otherwise use a default. Default is chosen
+        # from drv, by the existence of outputs based on the expression
+        # `drv.bin or drv.out or drv`;
         (if drv.outputUnspecified or false
-            && drv.meta.outputsToInstall or null != null
-          then map (outName: drv.${outName}) drv.meta.outputsToInstall
+            && drv ? outputs
+          then map (outName: drv.${outName}) (
+            [ (lib.findFirst (out: builtins.elem out drv.outputs) null
+                             (["bin" "out"] ++ drv.outputs)) ] )
           else [ drv ])
         # Add any extra outputs specified by the caller of `buildEnv`.
         ++ lib.filter (p: p!=null)
