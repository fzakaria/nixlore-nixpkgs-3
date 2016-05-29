From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: respect user-chosen output even with extraOutputsToInstall
Date: Sun, 29 May 2016 21:45:21 +0000
Message-ID: <15816.patch.f15d8009c912@nixpkgs.nixlore.dev>
In-Reply-To: <15816@nixpkgs.nixlore.dev>
References: <15816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15816/commits/f15d8009c9129c5dbeb0c1750c88c0ce3ae85f09
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index dc05ec1678cb..2d87f793637b 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -52,13 +52,13 @@ runCommand name
         # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
         # to exist in mkDerivation-created cases. The other cases (e.g. runCommand)
         # aren't expected to have multiple outputs.
-        (if drv.outputUnspecified or false
-            && drv.meta.outputsToInstall or null != null
+        if drv.outputUnspecified or false
+           && drv.meta.outputsToInstall or null != null
           then map (outName: drv.${outName}) drv.meta.outputsToInstall
-          else [ drv ])
+               ++ lib.filter (p: p!=null)
+                  (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall)
+          else [ drv ];
         # Add any extra outputs specified by the caller of `buildEnv`.
-        ++ lib.filter (p: p!=null)
-          (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall);
       priority = drv.meta.priority or 5;
     }) paths);
     preferLocalBuild = true;
