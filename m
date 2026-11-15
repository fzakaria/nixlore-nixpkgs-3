From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages_latest.rtl8821cu: unstable-2025-12-15 -> unstable-2026-08-21
Date: Sun, 15 Nov 2026 04:25:53 +0000
Message-ID: <588465.patch.2de10de0bd0c@nixpkgs.nixlore.dev>
In-Reply-To: <588465@nixpkgs.nixlore.dev>
References: <588465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588465/commits/2de10de0bd0ca4be45b63529c4bb140715855205
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to try to clear up some of these failures.

```text
x86_64-linux
❌ 6 packages failed to build:
- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxKernel.packages.linux_6_12.rtl8821cu
- linuxKernel.packages.linux_6_6.rtl8821cu
- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_7_3.rtl8821cu)
- linuxPackages_xanmod_latest.rtl8821cu (linuxKernel.packages.linux_xanmod_latest.rtl8821cu, linuxPackages_xanmod_stable.rtl8821cu)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)
✅ 2 packages built:
- linuxPackages.rtl8821cu (linuxKernel.packages.linux_6_18.rtl8821cu)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)
```

```text
aarch64-linux
❌ 4 packages failed to build:
- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxKernel.packages.linux_6_12.rtl8821cu
- linuxKernel.packages.linux_6_6.rtl8821cu
- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_7_3.rtl8821cu)
✅ 1 package built:
- linuxPackages.rtl8821cu (linuxKernel.packages.linux_6_18.rtl8821cu)
```
---
 pkgs/os-specific/linux/rtl8821cu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821cu/default.nix b/pkgs/os-specific/linux/rtl8821cu/default.nix
index 719c6994046b..17b3958c0cde 100644
--- a/pkgs/os-specific/linux/rtl8821cu/default.nix
+++ b/pkgs/os-specific/linux/rtl8821cu/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtl8821cu";
-  version = "${kernel.version}-unstable-2025-12-15";
+  version = "${kernel.version}-unstable-2026-08-21";
 
   src = fetchFromGitHub {
     owner = "morrownr";
     repo = "8821cu-20210916";
-    rev = "7f63a9da2e8ed83403f6f920e9b1628a37b38ef4";
-    hash = "sha256-RgGO6r2mx6MiDOWpPJIC0MvX7rejWu+TdHWtsW1PNOY=";
+    rev = "bda65aac150d2cde0df9603206eec23a6f3b77c4";
+    hash = "sha256-9qaQdvXL4aBnXnIJkhHu+e3VMuAQQq8MVoL7N36Vz90=";
   };
 
   hardeningDisable = [ "pic" ];
