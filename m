From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use mirroring in NixOS not only for fetchurl.
Date: Wed, 09 Sep 2015 13:19:40 +0000
Message-ID: <9750.patch.b6139538809a@nixpkgs.nixlore.dev>
In-Reply-To: <9750@nixpkgs.nixlore.dev>
References: <9750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9750/commits/b6139538809a5a4e0dfc45b86aa6cb83a1d22978
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is just an initial mockup to discuss how the caching could
be done. It is by no way functional or even correct syntax.
---
 maintainers/scripts/copy-tarballs.pl    | 41 +++++++++++++++----------
 maintainers/scripts/find-tarballs.nix   | 12 ++++----
 pkgs/build-support/fetchgit/builder.sh  | 12 ++++++--
 pkgs/build-support/fetchgit/default.nix |  9 ++++++
 pkgs/build-support/fetchurl/builder.sh  |  7 +++--
 pkgs/build-support/fetchurl/default.nix | 19 +++++++++++-
 6 files changed, 72 insertions(+), 28 deletions(-)

diff --git a/maintainers/scripts/copy-tarballs.pl b/maintainers/scripts/copy-tarballs.pl
index c6d77529dd49..73a03717adbd 100755
--- a/maintainers/scripts/copy-tarballs.pl
+++ b/maintainers/scripts/copy-tarballs.pl
@@ -23,9 +23,10 @@ mkpath("$tarballsCache/sha1");
 mkpath("$tarballsCache/sha256");
 
 foreach my $file (@{$data->{list}->{attrs}}) {
-    my $url = $file->{attr}->{url}->{string}->{value};
-    my $algo = $file->{attr}->{type}->{string}->{value};
-    my $hash = $file->{attr}->{hash}->{string}->{value};
+    my $fetchType = $file->{attr}->{fetchType}->{string}->{value};
+    my $fetchArguments = $file->{attr}->{fetchArguments}->{attrs};
+    my $url = $fetchArguments->{attr}->{url}->{string}->{value};
+    my $hash = $fetchArguments->{attr}->{hash}->{string}->{value};
 
     if ($url !~ /^http:/ && $url !~ /^https:/ && $url !~ /^ftp:/ && $url !~ /^mirror:/) {
         print STDERR "skipping $url (unsupported scheme)\n";
@@ -60,7 +61,7 @@ foreach my $file (@{$data->{list}->{attrs}}) {
         next;
     }
 
-    my $dstPath = "$tarballsCache/$fn";
+    my $dstPath = "$tarballsCache/$fetchType/$hash";
 
     next if -e $dstPath;
 
@@ -71,7 +72,24 @@ foreach my $file (@{$data->{list}->{attrs}}) {
     $ENV{QUIET} = 1;
     $ENV{PRINT_PATH} = 1;
     my $fh;
-    my $pid = open($fh, "-|", "nix-prefetch-url", "--type", $algo, $url, $hash) or die;
+    my %nixPrefetch = (
+        "url" =>
+          sub {
+            local $algo = $fetchArguments->{attr}->{algo}->{string}->{value};
+            return open($fh, "-|", "nix-prefetch-url", "--type", $algo, $url, $hash) or die;
+          },
+        "git" =>
+          sub {
+            local $out = "--out " ++ $fetchArguments->{attr}->{out}->{string}->{value};
+            local $rev = "--rev " ++ $fetchArguments->{attr}->{ref}->{string}->{value};
+            local $leaveDotGit = if ($fetchArguments->{attr}->{leaveDotGit}->{bool}->{value} == 1) "--leave-dotGit" else "";
+            local $deepClone = if ($fetchArguments->{attr}->{deepClone}->{bool}->{value} == 1) "--deepClone" else "";
+            local $fetchSubmodules = if ($fetchArguments->{attr}->{fetchSubmodules}->{bool}->{value} == 1) "--fetch-submodules" else "";
+            local $branchName = if ($fetchArguments->{attr}->{branchName}->{string}->{value} != "") "--branch-name $fetchArguments->{attr}->{branchName}->{string}->{value}" else "";
+            return open($fh, "-|", "nix-prefetch-git", "--builder", "--url", $url, "--hash", $hash, $out, $rev, $leaveDotGit, $deepClone, $fetchSubmodules, $branchName ) or die;
+          }
+    );
+    my $pid = $nixPrefetch{$fetchType};
     waitpid($pid, 0) or die;
     if ($? != 0) {
         print STDERR "failed to fetch $url: $?\n";
@@ -81,17 +99,6 @@ foreach my $file (@{$data->{list}->{attrs}}) {
 
     die unless -e $storePath;
 
-    cp($storePath, $dstPath) or die;
+    `tar -cJf $dstPath -C $(dirname $storePath) $storePath` or die;
 
-    my $md5 = hashFile("md5", 0, $storePath) or die;
-    symlink("../$fn", "$tarballsCache/md5/$md5");
-
-    my $sha1 = hashFile("sha1", 0, $storePath) or die;
-    symlink("../$fn", "$tarballsCache/sha1/$sha1");
-
-    my $sha256 = hashFile("sha256", 0, $storePath) or die;
-    symlink("../$fn", "$tarballsCache/sha256/$sha256");
-
-    $sha256 = hashFile("sha256", 1, $storePath) or die;
-    symlink("../$fn", "$tarballsCache/sha256/$sha256");
 }
diff --git a/maintainers/scripts/find-tarballs.nix b/maintainers/scripts/find-tarballs.nix
index 5d0cb19aba43..f04a2d7cf343 100644
--- a/maintainers/scripts/find-tarballs.nix
+++ b/maintainers/scripts/find-tarballs.nix
@@ -1,4 +1,4 @@
-# This expression returns a list of all fetchurl calls used by all
+# This expression returns a list of all fetchFOO calls used by all
 # packages reachable from release.nix.
 
 with import ../.. { };
@@ -8,14 +8,14 @@ let
 
   root = removeAttrs (import ../../pkgs/top-level/release.nix { }) [ "tarball" "unstable" ];
 
-  uniqueUrls = map (x: x.file) (genericClosure {
-    startSet = map (file: { key = file.url; inherit file; }) urls;
+  uniqueFetches = map (x: x.file) (genericClosure {
+    startSet = map (file: { key = file.url; inherit file; }) fetches;
     operator = const [ ];
   });
 
-  urls = map (drv: { url = head drv.urls; hash = drv.outputHash; type = drv.outputHashAlgo; }) fetchurlDependencies;
+  fetches = map (drv: { fetchType = drv.fetchType; fetchArguments = drv.fetchArguments; }) fetchDependencies;
 
-  fetchurlDependencies = filter (drv: drv.outputHash or "" != "" && drv ? urls) dependencies;
+  fetchDependencies = filter (drv: drv.outputHash or "" != "" && drv ? fetchType) dependencies;
 
   dependencies = map (x: x.value) (genericClosure {
     startSet = map keyDrv (derivationsIn' root);
@@ -42,4 +42,4 @@ let
 
   canEval = val: (builtins.tryEval val).success;
 
-in uniqueUrls
+in uniqueFetches
diff --git a/pkgs/build-support/fetchgit/builder.sh b/pkgs/build-support/fetchgit/builder.sh
index 64eea4ae1000..ad6a20ae6780 100644
--- a/pkgs/build-support/fetchgit/builder.sh
+++ b/pkgs/build-support/fetchgit/builder.sh
@@ -6,10 +6,18 @@ source $stdenv/setup
 
 header "exporting $url (rev $rev) into $out"
 
-$fetcher --builder --url "$url" --out "$out" --rev "$rev" \
+success=`$fetcher --builder --url "$url" --out "$out" --rev "$rev" \
   ${leaveDotGit:+--leave-dotGit} \
   ${deepClone:+--deepClone} \
   ${fetchSubmodules:+--fetch-submodules} \
-  ${branchName:+--branch-name "$branchName"}
+  ${branchName:+--branch-name "$branchName"}`
+
+if [ success != 0 ]; then
+    export url=$url
+    export outputHash=$outputHash
+    export fetchType=$fetchType
+    source ../fetchurl/builder.sh
+    tryHashedMirrors
+fi
 
 stopNest
diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 8ddb6a85d0c2..0e706a292b83 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -65,4 +65,13 @@ stdenv.mkDerivation {
     ];
 
   preferLocalBuild = true;
+
+  # See in ../fetchurl/default.nix for description.
+  fetchType = "git";
+  fetchArguments = {
+     url = url;
+     hash = outputHash;
+     type = outputHashAlgo;
+     inherit out rev leaveDotGit deepClone fetchSubmodules branchName;
+  };
 }
diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 66792229585a..d41941ab2351 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -57,12 +57,15 @@ tryHashedMirrors() {
     fi
 
     for mirror in $hashedMirrors; do
-        url="$mirror/$outputHashAlgo/$outputHash"
+        url="$mirror/$fetchType/$outputHash"
         if $curl --retry 0 --connect-timeout "${NIX_CONNECT_TIMEOUT:-15}" \
             --fail --silent --show-error --head "$url" \
             --write-out "%{http_code}" --output /dev/null > code 2> log; then
             tryDownload "$url"
-            if test -n "$success"; then finish; fi
+            if test -n "$success"; then
+                tar -xxf $downloadedFile -C $(dirname $downloadedFile)
+                finish;
+            fi
         else
             # Be quiet about 404 errors, which we interpret as the file
             # not being present on this particular mirror.
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index b1dc6e7be31b..c75ccc0f1a44 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -77,6 +77,16 @@ in
   # URLs (resulting from resolving mirror:// URLs) to $out.
   showURLs ? false
 
+, # Identifier that specifies the associated nix-prefetch-FOO method.
+  # Every nix-prefetch-FOO method has a unique identifier fetchType =
+  # FOO. Arguments needed to execute the nix-prefetch-FOO method
+  # are passed within fetchArguments.
+  # fetchType is helpful for centrally caching or mirroring all downloads
+  # that nixpkgs rely on.
+  # NOTE: fetchType is an internal argument and should not be set within
+  #       a nixpkg expression. It is only exposed for, e.g., fetchzip.
+  fetchType ? "url"
+
 , # Meta information, if any.
   meta ? {}
 }:
@@ -94,7 +104,7 @@ let
 
 in
 
-if (!hasHash) then throw "Specify hash for fetchurl fixed-output derivation: ${stdenv.lib.concatStringsSep ", " urls_}" else stdenv.mkDerivation {
+if (!hasHash) then throw "Specify hash for fetchurl fixed-output derivation: ${stdenv.lib.concatStringsSep ", " urls_}" else stdenv.mkDerivation rec {
   name =
     if showURLs then "urls"
     else if name != "" then name
@@ -124,5 +134,12 @@ if (!hasHash) then throw "Specify hash for fetchurl fixed-output derivation: ${s
   # traffic, so don't do that.
   preferLocalBuild = true;
 
+  inherit fetchType;
+  fetchArguments = {
+     url = head urls;
+     hash = outputHash;
+     type = outputHashAlgo;
+  };
+
   inherit meta;
 }
