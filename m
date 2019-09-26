From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kernel/modules-closure.sh: fix the modules closure
Date: Thu, 26 Sep 2019 11:42:06 +0000
Message-ID: <69511.patch.a25de747e130@nixpkgs.nixlore.dev>
In-Reply-To: <69511@nixpkgs.nixlore.dev>
References: <69511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69511/commits/a25de747e130db072afc05c64ac6ee17fb34dc84
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit the modules closure could reference nonsensical
pieces of data in to form of module parameters. These were treated
as seperate modules.

"modprobe --show-depends" outputs a line of the form
"insmod module_name module_args", we are only interested in the
module name, so we extract it with sed.

Also fixes a bug in the original implementation where the check for missing modules did not work as indended (the exit status of
modprobe was ignored due to a pipe).
---
 pkgs/build-support/kernel/modules-closure.sh | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 5658094872c8..b4354da24d12 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -22,10 +22,13 @@ echo "kernel version is $version"
 closure=
 for module in $rootModules; do
     echo "root module: $module"
-    deps=$(modprobe --config no-config -d $kernel --set-version "$version" --show-depends "$module" \
-        | sed 's/^insmod //') \
-        || if test -z "$allowMissing"; then exit 1; fi
+    # Obtain the module dependencies with modprobe.
+    rawdeps=$(modprobe --config no-config -d "$kernel" --set-version "$version" --show-depends "$module") \
+     || if test -z "$allowMissing"; then exit 1; fi
+
     if [[ "$deps" != builtin* ]]; then
+        # Extract the module name from modprobe output and throws away the insmod part and the module arguments.
+        deps=$(printf '%s' "$rawdeps" | sed 's/^insmod \([^ ]*\).*/\1/')
         closure="$closure $deps"
     fi
 done
