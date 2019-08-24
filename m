From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib: introduce lib.binPath
Date: Sat, 24 Aug 2019 14:40:17 +0000
Message-ID: <67392.patch.cd1315e54902@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392/commits/cd1315e54902566695ed457b5027b2911fa432c5
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of derivations have a *main* executable. For example pkgs.curl has
bin/curl, pkgs.bash has bin/bash. Writing those can be repetitive:

   "${lib.getBin pkgs.bash}/bin/bash"

Introduce a new `lib.binPath` function that can be used to infer a
default binary path for all packages.

   "${lib.binPath pkgs.bash}"

By default the binary is at $out/bin/$pname. For the package where that
doesn't match it's possible to provide a `meta.binPath` attribute that
contains the relative path to the binary.
---
 lib/attrsets.nix                   | 22 ++++++++++++++++++++++
 lib/default.nix                    |  2 +-
 pkgs/stdenv/generic/check-meta.nix |  3 +++
 3 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 086c3d746fc1..5f410072ed99 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -470,6 +470,28 @@ rec {
   getLib = getOutput "lib";
   getDev = getOutput "dev";
 
+  /* Returns the path to the binary in the package.
+     Useful for packages that only have one binary.
+
+     By default the package binary will be "$out/bin/$pname".
+     The default can be overridden by setting the `meta.binPath` attributte to
+     an absolute path within the package. Eg: "/bin/foo".
+
+     NOTE: this function is only building the path to the binary. The binary
+           is not guaranteed to exist.
+
+     Example:
+       binPath pkgs.bash
+       => "/nix/store/vwcxfvl2p0rnw2w6lqa2ax0wbcahlsss-bash-interactive-4.4-p23/bin/bash"
+  */
+  binPath = pkg:
+    let
+      out = getBin pkg;
+      pname = pkg.pname or ((builtins.parseDrvName pkg.name).name);
+      binPath = pkg.meta.binPath or "/bin/${pname}";
+    in
+      "${out}${binPath}";
+
   /* Pick the outputs of packages to place in buildInputs */
   chooseDevOutputs = drvs: builtins.map getDev drvs;
 
diff --git a/lib/default.nix b/lib/default.nix
index 9f7a088d792d..90409b779c8f 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -70,7 +70,7 @@ let
       genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting getOutput getBin
-      getLib getDev chooseDevOutputs zipWithNames zip;
+      getLib getDev binPath chooseDevOutputs zipWithNames zip;
     inherit (lists) singleton forEach foldr fold foldl foldl' imap0 imap1
       concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range partition zipListsWith zipLists
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 21ae809a2225..199b05bd3e19 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -203,6 +203,9 @@ let
     isIbusEngine = bool;
     isGutenprint = bool;
     badPlatforms = platforms;
+    # Set binPath to define the main executable of the derivation. See
+    # lib.binPath .
+    binPath = str;
   };
 
   checkMetaAttr = k: v:
