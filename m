From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] stage-2: allow overriding init daemon
Date: Wed, 13 Jul 2016 18:48:58 +0000
Message-ID: <16930.patch.df9c91c3acb3@nixpkgs.nixlore.dev>
In-Reply-To: <16930@nixpkgs.nixlore.dev>
References: <16930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16930/commits/df9c91c3acb36afd3140e3416ef7ddca9b4090ba
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-2-init.sh | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 4a7f073ea8ad..9874b082b659 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -2,6 +2,8 @@
 
 systemConfig=@systemConfig@
 
+initDaemon=systemd
+
 export HOME=/root
 
 
@@ -82,6 +84,9 @@ for o in $(cat /proc/cmdline); do
             set -- $(IFS==; echo $o)
             resumeDevice=$2
             ;;
+        init2=*)
+            set -- $(IFS==; echo $o)
+            initDaemon=$2
     esac
 done
 
@@ -209,4 +214,4 @@ echo "starting systemd..."
 PATH=/run/current-system/systemd/lib/systemd \
     MODULE_DIR=/run/booted-system/kernel-modules/lib/modules \
     LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive \
-    exec systemd
+    exec $initDaemon
