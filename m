From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] modules-closure: fix for structuredAttrs
Date: Sun, 27 Oct 2019 10:49:09 +0000
Message-ID: <72074.patch.86e1a96d2708@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/86e1a96d2708eb186436961a1a0fea9c843f271d
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/modules-closure.nix | 9 +++++++--
 pkgs/build-support/kernel/modules-closure.sh  | 8 +++-----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.nix b/pkgs/build-support/kernel/modules-closure.nix
index d82e279799ba..a037f3c42a06 100644
--- a/pkgs/build-support/kernel/modules-closure.nix
+++ b/pkgs/build-support/kernel/modules-closure.nix
@@ -8,8 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   name = kernel.name + "-shrunk";
-  builder = ./modules-closure.sh;
+  buildCommand = builtins.readFile ./modules-closure.sh;
   nativeBuildInputs = [ nukeReferences kmod ];
-  inherit kernel firmware rootModules allowMissing;
+  inherit rootModules;
+  env = {
+    kernel = "${kernel}";
+    firmware = "${firmware}";
+    inherit allowMissing;
+  };
   allowedReferences = ["out"];
 }
diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 220f3b00a771..b539043fbde2 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -1,14 +1,12 @@
-source $stdenv/setup
-
 # When no modules are built, the $out/lib/modules directory will not
 # exist. Because the rest of the script assumes it does exist, we
 # handle this special case first.
 if ! test -d "$kernel/lib/modules"; then
-    if test -z "$rootModules" || test -n "$allowMissing"; then
+    if test -z "${rootModules[*]}" || test -n "$allowMissing"; then
         mkdir -p "$out"
         exit 0
     else
-        echo "Required modules: $rootModules"
+        echo "Required modules: ${rootModules[*]}"
         echo "Can not derive a closure of kernel modules because no modules were provided."
         exit 1
     fi
@@ -20,7 +18,7 @@ echo "kernel version is $version"
 
 # Determine the dependencies of each root module.
 closure=
-for module in $rootModules; do
+for module in "${rootModules[@]}"; do
     echo "root module: $module"
     deps=$(modprobe --config no-config -d $kernel --set-version "$version" --show-depends "$module" \
         | sed 's/^insmod //') \
