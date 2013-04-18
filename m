From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] Include store paths used in an initrd in its closure.
Date: Thu, 18 Apr 2013 17:05:13 +0000
Message-ID: <470.patch.9bbe070fe250@nixpkgs.nixlore.dev>
In-Reply-To: <470@nixpkgs.nixlore.dev>
References: <470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470/commits/9bbe070fe2505571619c247592907071e23ccc9a
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/make-initrd.sh | 2 ++
 pkgs/build-support/vm/default.nix        | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index f6cadaf02819..b1fef482b202 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -37,6 +37,8 @@ storePaths=$(perl $pathsFromGraph closure-*)
 # Put the closure in a gzipped cpio archive.
 mkdir -p $out
 (cd root && find * -print0 | cpio -o -H newc --null | $compressor > $out/initrd)
+mkdir $out/depends
+ln -s $storePaths -t $out/depends
 
 if [ -n "$makeUInitrd" ]; then
     mv $out/initrd $out/initrd.gz
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 70352934ac7c..a8f4b12c4226 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -157,10 +157,12 @@ rec {
     echo "Now running: $command"
     test -n "$command"
 
-    exec switch_root /fs ${initrdUtils}/bin/bash -c "cd / ; $command $out ; ${teardown} \$?"
+    exec switch_root /fs ${bash}/bin/bash -c "cd / ; $command $out ; ${teardown} \$?"
     ${teardown} $?
   '';
 
+  definitrd = initrd linuxKernel;
+
   initrd = kernel: makeInitrd {
     contents = [
       { object = stage1Init kernel;
