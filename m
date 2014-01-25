From: "Wojciech Danilo" <wdanilo@chronos.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixing the bubmblebee support. Optirun logs are now created at /var/log/X.8.log.
Date: Sat, 25 Jan 2014 20:58:39 +0000
Message-ID: <1594.patch.dc7ae7de0a29@nixpkgs.nixlore.dev>
In-Reply-To: <1594@nixpkgs.nixlore.dev>
References: <1594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1594/commits/dc7ae7de0a29dc3eba1b45d8ce81f64ab5e2f790
X-GitHub-Login: wdanilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/bumblebee/xopts.patch      | 2 +-
 pkgs/tools/X11/bumblebee/xorg.conf.nvidia | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/bumblebee/xopts.patch b/pkgs/tools/X11/bumblebee/xopts.patch
index 9e44a8e9fd1a..61f7dd6f516c 100644
--- a/pkgs/tools/X11/bumblebee/xopts.patch
+++ b/pkgs/tools/X11/bumblebee/xopts.patch
@@ -5,7 +5,7 @@
        "-nolisten", "tcp",
        "-noreset",
 +      "-xkbdir", getenv("XKB_DIR"),
-+      "-logfile", "/dev/null",
++      "-logfile", "/var/log/X.8.log",
        "-verbose", "3",
        "-isolateDevice", pci_id,
        "-modulepath",
diff --git a/pkgs/tools/X11/bumblebee/xorg.conf.nvidia b/pkgs/tools/X11/bumblebee/xorg.conf.nvidia
index 31c417d6971e..0b79a36f0a78 100644
--- a/pkgs/tools/X11/bumblebee/xorg.conf.nvidia
+++ b/pkgs/tools/X11/bumblebee/xorg.conf.nvidia
@@ -26,7 +26,7 @@ Section "Device"
     VendorName "NVIDIA Corporation"
     Option "NoLogo" "true"
     Option "UseEDID" "false"
-    Option "ConnectedMonitor" "CRT-0"
+    Option "UseDisplayDevice" "none"
 EndSection
 
 Section "Screen"
