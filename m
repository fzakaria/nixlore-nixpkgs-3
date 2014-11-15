From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage-1: fix hibernation for device node symlinks
Date: Sat, 15 Nov 2014 18:46:45 +0000
Message-ID: <4995.patch.448c6fc31793@nixpkgs.nixlore.dev>
In-Reply-To: <4995@nixpkgs.nixlore.dev>
References: <4995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4995/commits/448c6fc31793c2237f24a3f44d1d9d89b8424c05
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 071eb8ee874c..b62aed4ead95 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -187,7 +187,7 @@ if test -e /sys/power/resume -a -e /sys/power/disk; then
         done
     fi
     if test -n "$resumeDev"; then
-        echo "$resumeDev" > /sys/power/resume 2> /dev/null || echo "failed to resume..."
+        readlink -f "$resumeDev" > /sys/power/resume 2> /dev/null || echo "failed to resume..."
     fi
 fi
 
