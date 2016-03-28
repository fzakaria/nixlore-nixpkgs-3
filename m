From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r8168: init at 8.041.01
Date: Mon, 28 Mar 2016 16:48:13 +0000
Message-ID: <14274.patch.7ddde547d712@nixpkgs.nixlore.dev>
In-Reply-To: <14274@nixpkgs.nixlore.dev>
References: <14274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14274/commits/7ddde547d712408824aa575e078654ef2b62fa39
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8168/4.5.patch   | 13 ++++++
 pkgs/os-specific/linux/r8168/default.nix | 51 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/os-specific/linux/r8168/4.5.patch
 create mode 100644 pkgs/os-specific/linux/r8168/default.nix

diff --git a/pkgs/os-specific/linux/r8168/4.5.patch b/pkgs/os-specific/linux/r8168/4.5.patch
new file mode 100644
index 000000000000..ad8195a2f0f5
--- /dev/null
+++ b/pkgs/os-specific/linux/r8168/4.5.patch
@@ -0,0 +1,13 @@
+diff --git a/src/r8168_n.c b/src/r8168_n.c
+index d197630..b47419d 100755
+--- a/src/r8168_n.c
++++ b/src/r8168_n.c
+@@ -4209,7 +4209,7 @@ static netdev_features_t rtl8168_fix_features(struct net_device *dev,
+         spin_lock_irqsave(&tp->lock, flags);
+         if (dev->mtu > ETH_DATA_LEN) {
+                 features &= ~NETIF_F_ALL_TSO;
+-                features &= ~NETIF_F_ALL_CSUM;
++                features &= ~NETIF_F_CSUM_MASK;
+         }
+         spin_unlock_irqrestore(&tp->lock, flags);
+ 
diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
new file mode 100644
index 000000000000..d4fdaf4d7da3
--- /dev/null
+++ b/pkgs/os-specific/linux/r8168/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchurl, nukeReferences, kernel ? null }:
+
+
+with stdenv.lib;
+
+
+stdenv.mkDerivation rec {
+  name = "r8168-${version}-${kernel.version}";
+  version = "8.041.01";
+
+  # NOTE: there is an unnofficial github mirror for the source as well
+  src = fetchurl {
+    url = "http://12244.wpc.azureedge.net/8012244/drivers/rtdrivers/cn/nic/0004-r8168-8.041.01.tar.bz2";
+    sha256 = "0qpc72svjcnc7i812px4b8z1jd1xjal3q4v8xa3z60nr3l2d45vh";
+  };
+
+  preBuild = ''
+    ${optionalString (versionAtLeast kernel.version "4.5") "patch -p1 < ${./4.5.patch}"}
+    substituteInPlace src/Makefile \
+      --replace "\$(shell uname -r)" "${kernel.modDirVersion}" \
+      --replace "/lib/modules" "${kernel.dev}/lib/modules" \
+  '';
+
+  makeFlags = [ "clean" "modules" ];
+
+  installPhase = ''
+      mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/"
+      install -v -D -m 644 src/r8168.ko "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/"
+  '';
+
+  dontStrip = true;
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    # Prevent kernel modules from depending on the Linux -dev output.
+    nuke-refs $(find $out -name "*.ko")
+  '';
+
+  meta = {
+    description = "Linux kernel module for Realtek Gigabit Ethernet controllers";
+    longDescription = ''
+        Linux device driver released for RealTek RTL8168B/8111B, RTL8168C/8111C,
+        RTL8168CP/8111CP, RTL8168D/8111D, RTL8168DP/8111DP, and RTL8168E/8111E
+        Gigabit Ethernet controllers with PCI-Express interface.
+      '';
+    platforms = [ "x86_64-linux" "i686-linux" ];
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ sheenobu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3dd70f1231ad..d9f6309e7c2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10658,6 +10658,8 @@ in
                           # callPackage ../os-specific/linux/nvidia-x11/beta.nix { };
     nvidia_x11           = callPackage ../os-specific/linux/nvidia-x11 { };
 
+    r8168 = callPackage ../os-specific/linux/r8168 { };
+
     rtl8723bs = callPackage ../os-specific/linux/rtl8723bs { };
 
     rtl8812au = callPackage ../os-specific/linux/rtl8812au { };
