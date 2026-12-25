From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.nvidiaPackages.legacy_580: 580.196.11 -> 580.196.11.v01
Date: Fri, 25 Dec 2026 22:49:50 +0000
Message-ID: <607425.patch.ded4cfcf526a@nixpkgs.nixlore.dev>
In-Reply-To: <607425@nixpkgs.nixlore.dev>
References: <607425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607425/commits/ded4cfcf526a3bc9df4820a0e3235af45a5ec42b
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA publishes additional branches with compatibility fixes outside of the usual release schedule.
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 38 +++++++++++++++----
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index eb2cdc8aee16..cf3a84a41495 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -123,14 +123,36 @@ rec {
   # adding to the `nvidia_x11_legacy*` entries.
 
   # LTSB supported until Aug 2028
-  legacy_580 = generic {
-    version = "580.196.11";
-    sha256_64bit = "sha256-/8mehS0xzA0B0kajU3TI/xgDW0rbMo6tTNBu+HjaxX4=";
-    sha256_aarch64 = "sha256-OEmotMtzovJ/jjGL6z+Dm9ClpbVqyS89yykymgvGzAQ=";
-    openSha256 = "sha256-A2N5vzN2ytANW/XN7JxdnGeGK3hl/TTJTwr7NdUPg+E=";
-    settingsSha256 = "sha256-ofNYUxXGOtC5F1X1C04pd/3JFV931ovWDatkiId9nzA=";
-    persistencedSha256 = "sha256-cb0YHUtOg7LCXVzfak6j567DW2SN3tTReFMOL/QT7Zc=";
-  };
+  legacy_580 =
+    let
+      # https://github.com/NVIDIA/open-gpu-kernel-modules/commits/580-linux-compat/
+      version = "580.196.11.v01";
+      rev = "f35bc0d0db2bcde87116902f0fe136a095c4df46";
+      hash = "sha256-HpGabVJbFQ/HQbjfKJSlHn2ClV7YeX68u6H+SbJB0T4=";
+    in
+    (generic {
+      version = "580.196.11";
+      sha256_64bit = "sha256-/8mehS0xzA0B0kajU3TI/xgDW0rbMo6tTNBu+HjaxX4=";
+      sha256_aarch64 = "sha256-OEmotMtzovJ/jjGL6z+Dm9ClpbVqyS89yykymgvGzAQ=";
+      openSha256 = "sha256-A2N5vzN2ytANW/XN7JxdnGeGK3hl/TTJTwr7NdUPg+E=";
+      settingsSha256 = "sha256-ofNYUxXGOtC5F1X1C04pd/3JFV931ovWDatkiId9nzA=";
+      persistencedSha256 = "sha256-cb0YHUtOg7LCXVzfak6j567DW2SN3tTReFMOL/QT7Zc=";
+      broken = kernel.kernelAtLeast "7.4";
+      # Fixed with override below
+      brokenOpen = false;
+    }).overrideAttrs
+      (old: {
+        passthru = old.passthru // {
+          open = old.passthru.open.overrideAttrs {
+            version = "${version}-${kernel.version}";
+            src = fetchFromGitHub {
+              owner = "NVIDIA";
+              repo = "open-gpu-kernel-modules";
+              inherit rev hash;
+            };
+          };
+        };
+      });
 
   # Last one without the bug reported here:
   # https://bbs.archlinux.org/viewtopic.php?pid=2155426#p2155426
