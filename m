From: "Frank Fang" <fangshijie2001@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wechat-uos: fix update script output path
Date: Mon, 09 Nov 2026 14:18:09 +0000
Message-ID: <585494.patch.83185b10569a@nixpkgs.nixlore.dev>
In-Reply-To: <585494@nixpkgs.nixlore.dev>
References: <585494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585494/commits/83185b10569a4a5cbd47c25509b5622ef401974f
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers/scripts/update.nix (and nixpkgs-update) run update scripts with the nixpkgs checkout as CWD. The relative `cat >sources.nix` therefore created an untracked file at the repository root, so nixpkgs-update saw an empty git diff and never opened an update PR:
https://nixpkgs-update-logs.nixos.org/wechat-uos/2026-10-29.log

Also make download failures fatal and use the per-iteration version when building package URLs.

Assisted-by: omp deepseek/deepseek-flash
---
 pkgs/by-name/we/wechat-uos/update.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wechat-uos/update.sh b/pkgs/by-name/we/wechat-uos/update.sh
index 2ca93ef8442c..fc5fe063c2c9 100755
--- a/pkgs/by-name/we/wechat-uos/update.sh
+++ b/pkgs/by-name/we/wechat-uos/update.sh
@@ -1,6 +1,12 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix git curl cacert nix-prefetch-git gzip
 
+set -euo pipefail
+
+# maintainers/scripts/update.nix (and nixpkgs-update) invoke update scripts with
+# the nixpkgs checkout as CWD; resolve paths relative to this script instead.
+cd -- "$(dirname -- "$0")"
+
 base_url_suffix="https://pro-store-packages.uniontech.com/appstore/dists/eagle-pro/appstore/binary-"
 base_url_appendix="/Packages.gz"
 target_package="com.tencent.wechat"
@@ -40,7 +46,7 @@ do
     }
     ')
     hash+=("$(nix-hash --to-sri --type sha256 $sha256sum)")
-    url+=("https://pro-store-packages.uniontech.com/appstore/pool/appstore/c/com.tencent.wechat/com.tencent.wechat_"$version"_"$i".deb")
+    url+=("https://pro-store-packages.uniontech.com/appstore/pool/appstore/c/com.tencent.wechat/com.tencent.wechat_"$current_version"_"$i".deb")
 done
 
 cat >sources.nix <<EOF
