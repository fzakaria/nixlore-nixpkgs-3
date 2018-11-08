From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_x11_beta: stable -> 415.13
Date: Thu, 08 Nov 2018 22:23:22 +0000
Message-ID: <49950.patch.d63cc009ca32@nixpkgs.nixlore.dev>
In-Reply-To: <49950@nixpkgs.nixlore.dev>
References: <49950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49950/commits/d63cc009ca32af8a9692bcc7035d8a521f7caf22
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 97e5b3aa70ad..f59f23c5198d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -36,8 +36,13 @@ rec {
     patches = lib.optional (kernel.meta.branch == "4.19") ./drm_mode_connector.patch;
   };
 
-  # No active beta right now
-  beta = stable;
+  # Should evaluate to stable when there is no active beta
+  beta = generic {
+    version = "415.13";
+    sha256_64bit = "0nk4a45a93qc98gy5lkb14v7m837p0635kpynrr2mqa8p1vnvlia";
+    settingsSha256 = "0i112bl4691s07g7lic0j83rx9672jzq108pi10vq4cxrdqcr3s9";
+    persistencedSha256 = "1ifd7vjznwvddvh4xcylk3rsf7ypxkh0x9pkwn3cv0i29zvq5rmg";
+  };
 
   legacy_340 = generic {
     version = "340.104";
