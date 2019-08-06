From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel/modules-closure.sh: fix the modules closure
Date: Tue, 06 Aug 2019 22:14:19 +0000
Message-ID: <66235.patch.d40ba6486cdc@nixpkgs.nixlore.dev>
In-Reply-To: <66235@nixpkgs.nixlore.dev>
References: <66235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66235/commits/d40ba6486cdcb66bf975474d8f72c52e4bd54c6b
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
---
 pkgs/build-support/kernel/modules-closure.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 5658094872c8..b481551de938 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -22,9 +22,11 @@ echo "kernel version is $version"
 closure=
 for module in $rootModules; do
     echo "root module: $module"
-    deps=$(modprobe --config no-config -d $kernel --set-version "$version" --show-depends "$module" \
-        | sed 's/^insmod //') \
-        || if test -z "$allowMissing"; then exit 1; fi
+    # obtain the module dependencies with modprobe. Extracts the module name from modprobe output and throws away the insmod part and the module arguments.
+    deps=$(modprobe --config no-config -d "$kernel" --set-version "$version" --show-depends "$module" \
+        | sed 's/^insmod \([^ ]*\).*/\1/')
+
+    if test 0 -ne $? && test -z "$allowMissing"; then exit 1; fi
     if [[ "$deps" != builtin* ]]; then
         closure="$closure $deps"
     fi
