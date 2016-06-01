From: "Nahum Shalman" <nshalman@omniti.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage2: if no /proc, also mount /sys
Date: Wed, 01 Jun 2016 13:29:44 +0000
Message-ID: <15895.patch.9b0a5ced139e@nixpkgs.nixlore.dev>
In-Reply-To: <15895@nixpkgs.nixlore.dev>
References: <15895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15895/commits/9b0a5ced139e358a2c362b4f934272db3073826d
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-2-init.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 1b5b22c2005a..4a7f073ea8ad 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -41,6 +41,8 @@ if [ ! -e /proc/1 ]; then
     mount -n -t proc proc /proc
     mkdir -m 0755 -p /dev
     mount -t devtmpfs devtmpfs /dev
+    mkdir -m 0755 -p /sys
+    mount -t sysfs sysfs /sys
 fi
 
 
