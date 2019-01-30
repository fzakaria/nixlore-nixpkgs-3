From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_x11_beta: nvidia_x11 -> 418.30
Date: Wed, 30 Jan 2019 21:28:51 +0000
Message-ID: <54965.patch.225db59e7656@nixpkgs.nixlore.dev>
In-Reply-To: <54965@nixpkgs.nixlore.dev>
References: <54965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54965/commits/225db59e7656ff4a1192d2f3040a544cf4efb610
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/builder.sh  | 4 +++-
 pkgs/os-specific/linux/nvidia-x11/default.nix | 7 ++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 46ea5a55aa5b..e86736a1b840 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -74,7 +74,9 @@ installPhase() {
     if [ -n "$bin" ]; then
         # Install the X drivers.
         mkdir -p $bin/lib/xorg/modules
-        cp -p libnvidia-wfb.* $bin/lib/xorg/modules/
+        if [ -f libnvidia-wfb.so ]; then
+            cp -p libnvidia-wfb.* $bin/lib/xorg/modules/
+        fi
         mkdir -p $bin/lib/xorg/modules/drivers
         cp -p nvidia_drv.so $bin/lib/xorg/modules/drivers
         mkdir -p $bin/lib/xorg/modules/extensions
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index d76a1452455f..9eea9cf8100b 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -19,7 +19,12 @@ rec {
   stable = if stdenv.hostPlatform.system == "x86_64-linux" then stable_415 else legacy_390;
 
   # No active beta right now
-  beta = stable;
+  beta = generic {
+    version = "418.30";
+    sha256_64bit = "0n1rw80qw1bc9l8sxvk4f6qvaj85yawcxfa9h6irw10a119y5bf1";
+    settingsSha256 = "12yfvphr5h8fkgbvbwjx7nr9lr7xqmw6kf4c31i2cx3ji224yns1";
+    persistencedSha256 = "1sjp44hs92kkxiqdnb25l3dz64233hrxf7g8bj97iix257dgvv10";
+  };
 
   stable_415 = generic {
     version = "415.27";
