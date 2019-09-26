From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! kernel/modules-closure.sh: fix the modules closure
Date: Thu, 26 Sep 2019 11:42:07 +0000
Message-ID: <69511.patch.1eed31584ecd@nixpkgs.nixlore.dev>
In-Reply-To: <69511@nixpkgs.nixlore.dev>
References: <69511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69511/commits/1eed31584ecd46c72257a9a420dc82f597f62837
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/modules-closure.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index b4354da24d12..dbe1eb0eb13e 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -26,7 +26,7 @@ for module in $rootModules; do
     rawdeps=$(modprobe --config no-config -d "$kernel" --set-version "$version" --show-depends "$module") \
      || if test -z "$allowMissing"; then exit 1; fi
 
-    if [[ "$deps" != builtin* ]]; then
+    if [[ "$rawdeps" != builtin* ]]; then
         # Extract the module name from modprobe output and throws away the insmod part and the module arguments.
         deps=$(printf '%s' "$rawdeps" | sed 's/^insmod \([^ ]*\).*/\1/')
         closure="$closure $deps"
