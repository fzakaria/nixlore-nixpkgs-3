From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] make-tarball: also check for licenses & versions
Date: Wed, 18 Jul 2018 03:25:41 +0000
Message-ID: <43718.patch.9ac92448b2e7@nixpkgs.nixlore.dev>
In-Reply-To: <43718@nixpkgs.nixlore.dev>
References: <43718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43718/commits/9ac92448b2e77390d1d304e15e5ad370ed7403d1
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will block releases on missing licenses & version numbers.

Closes #43231
---
 maintainers/scripts/find-bad-packages.nix | 31 +++++++++++++++++++++++
 pkgs/top-level/make-tarball.nix           |  8 ++++++
 2 files changed, 39 insertions(+)
 create mode 100644 maintainers/scripts/find-bad-packages.nix

diff --git a/maintainers/scripts/find-bad-packages.nix b/maintainers/scripts/find-bad-packages.nix
new file mode 100644
index 000000000000..c814809bc231
--- /dev/null
+++ b/maintainers/scripts/find-bad-packages.nix
@@ -0,0 +1,31 @@
+# to run: nix-env -qa -f find-missing-versions.nix
+
+{ condition ? v: (builtins.parseDrvName v.name).version == ""
+, conditionName ? "missing version numbers"
+, nixpkgs ? import <nixpkgs> { config = {
+                                 allowUnsupportedSystem = true;
+                                 allowInsecure = true;
+                                 allowUnfree = true;
+                               };
+                             }
+}:
+
+with nixpkgs.lib;
+
+let toplevel = filterAttrs (n: v: let v' = tryEval v; in
+                    v'.success
+                 && isDerivation v'.value
+                 && v'.value.meta.available or false
+                 && (tryEval v'.value.name).success
+                 && (condition v'.value)
+               ) nixpkgs;
+    badPackages = attrNames toplevel;
+    inherit (nixpkgs) lib;
+    inherit (builtins) elem tryEval currentSystem;
+    inherit (lib) filterAttrs isDerivation const;
+in if badPackages == [] then []
+   else throw ''
+Some packages are ${conditionName}. Here is the list:
+
+- ${concatStringsSep "\n- " badPackages}
+   ''
diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
index f7f128547bae..5ebfe133ece8 100644
--- a/pkgs/top-level/make-tarball.nix
+++ b/pkgs/top-level/make-tarball.nix
@@ -100,6 +100,14 @@ releaseTools.sourceTarball rec {
     nix-instantiate --eval --strict --show-trace ./maintainers/scripts/eval-release.nix > /dev/null
     stopNest
 
+    header "checking for missing versions"
+    nix-instantiate --arg condition 'v: (builtins.parseDrvName v.name).version == ""' --argstr conditionName 'missing version numbers' --show-trace ./maintainers/scripts/find-bad-packages.nix
+    stopNest
+
+    header "checking for missing licenses"
+    nix-instantiate --arg condition 'v: (v ? meta) && (v.meta.license or null == null)' --argstr conditionName 'missing licenses' --show-trace ./maintainers/scripts/find-bad-packages.nix
+    stopNest
+
     header "checking find-tarballs.nix"
     nix-instantiate --readonly-mode --eval --strict --show-trace --json \
        ./maintainers/scripts/find-tarballs.nix \
