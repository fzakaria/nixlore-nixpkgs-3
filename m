From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] find-bad-packages: cleanup expression
Date: Wed, 18 Jul 2018 03:25:43 +0000
Message-ID: <43718.patch.74042ecc9219@nixpkgs.nixlore.dev>
In-Reply-To: <43718@nixpkgs.nixlore.dev>
References: <43718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43718/commits/74042ecc921956fa889ac4fa54a5898afcf8c92c
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Handle isHook meta
- Shorten long lines
---
 maintainers/scripts/find-bad-packages.nix | 14 +++++---------
 pkgs/top-level/make-tarball.nix           | 10 ++++++++--
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/maintainers/scripts/find-bad-packages.nix b/maintainers/scripts/find-bad-packages.nix
index c814809bc231..3a925c09fd6c 100644
--- a/maintainers/scripts/find-bad-packages.nix
+++ b/maintainers/scripts/find-bad-packages.nix
@@ -1,13 +1,8 @@
 # to run: nix-env -qa -f find-missing-versions.nix
 
-{ condition ? v: (builtins.parseDrvName v.name).version == ""
-, conditionName ? "missing version numbers"
-, nixpkgs ? import <nixpkgs> { config = {
-                                 allowUnsupportedSystem = true;
-                                 allowInsecure = true;
-                                 allowUnfree = true;
-                               };
-                             }
+{ condition
+, conditionName
+, nixpkgs ? import ../.. { }
 }:
 
 with nixpkgs.lib;
@@ -17,6 +12,7 @@ let toplevel = filterAttrs (n: v: let v' = tryEval v; in
                  && isDerivation v'.value
                  && v'.value.meta.available or false
                  && (tryEval v'.value.name).success
+                 && !(v.meta.isHook or false)
                  && (condition v'.value)
                ) nixpkgs;
     badPackages = attrNames toplevel;
@@ -27,5 +23,5 @@ in if badPackages == [] then []
    else throw ''
 Some packages are ${conditionName}. Here is the list:
 
-- ${concatStringsSep "\n- " badPackages}
+- [ ] ${concatStringsSep "\n- [ ] " badPackages}
    ''
diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
index 5ebfe133ece8..fe4d76ed2c0f 100644
--- a/pkgs/top-level/make-tarball.nix
+++ b/pkgs/top-level/make-tarball.nix
@@ -101,11 +101,17 @@ releaseTools.sourceTarball rec {
     stopNest
 
     header "checking for missing versions"
-    nix-instantiate --arg condition 'v: (builtins.parseDrvName v.name).version == ""' --argstr conditionName 'missing version numbers' --show-trace ./maintainers/scripts/find-bad-packages.nix
+    nix-instantiate --show-trace \
+       --arg condition 'v: (builtins.parseDrvName v.name).version == ""' \
+       --argstr conditionName 'missing version numbers' \
+       ./maintainers/scripts/find-bad-packages.nix
     stopNest
 
     header "checking for missing licenses"
-    nix-instantiate --arg condition 'v: (v ? meta) && (v.meta.license or null == null)' --argstr conditionName 'missing licenses' --show-trace ./maintainers/scripts/find-bad-packages.nix
+    nix-instantiate  --show-trace \
+      --arg condition 'v: (v.meta.license or null == null)' \
+      --argstr conditionName 'missing licenses' \
+      ./maintainers/scripts/find-bad-packages.nix
     stopNest
 
     header "checking find-tarballs.nix"
