From: "Al Zohali" <zohl@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-samus_4_4: init at 4.4-4
Date: Sat, 23 Jan 2016 21:04:02 +0000
Message-ID: <12576.patch.b5e7d6a5eef5@nixpkgs.nixlore.dev>
In-Reply-To: <12576@nixpkgs.nixlore.dev>
References: <12576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12576/commits/b5e7d6a5eef59f7a9d69fc958bc0084386e1ac9d
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/linux-samus-4.4.nix          | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-samus-4.4.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-samus-4.4.nix b/pkgs/os-specific/linux/kernel/linux-samus-4.4.nix
new file mode 100644
index 000000000000..2ef794858f5c
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-samus-4.4.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub, perl, buildLinux, ... } @ args:
+
+let
+  version = "4.4-4";
+  kernelVersion = "4.4.0";
+  branch = "4.4";
+
+  src = stdenv.mkDerivation {
+
+    name = "linux-samus-src-v${version}";
+
+    src = fetchFromGitHub {
+      owner = "raphael";
+      repo = "linux-samus";
+      rev = "v${version}";
+      sha256 = "09v5p9azgma643b35m97c8c7bll8nrcr4gvpi5rwzryaag4w4bs8";
+    };
+
+    dontBuild = true;
+    installPhase = ''
+      mkdir -p $out
+      cp -r build/linux/* $out/
+    '';
+  };
+
+in import ./generic.nix (args // rec {
+
+  inherit src;
+
+  version = kernelVersion;
+
+  extraMeta.branch = branch;
+  extraMeta.hydraPlatforms = [];
+
+  extraConfig = ''
+    LEDS_PCA9685 n
+    SND_SOC n
+  '';
+
+  features.iwlwifi = true;
+  features.efiBootStub = true;
+  features.needsCifsUtils = true;
+  features.canDisableNetfilterConntrackHelpers = true;
+  features.netfilterRPFilter = true;
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db389d42c351..49064a30b795 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10006,6 +10006,8 @@ let
     kernelPatches = [ kernelPatches.bridge_stp_helper ];
   };
 
+  linux_samus_4_4 = callPackage ../os-specific/linux/kernel/linux-samus-4.4.nix { };
+
   linux_3_10 = callPackage ../os-specific/linux/kernel/linux-3.10.nix {
     kernelPatches = [ kernelPatches.bridge_stp_helper ]
       ++ lib.optionals ((platform.kernelArch or null) == "mips")
@@ -10259,6 +10261,8 @@ let
                                                      linuxPackages_self);
                            in recurseIntoAttrs linuxPackages_self;
 
+  linuxPackages_samus_4_4 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_samus_4_4 linuxPackages_samus_4_4);
+
   # Build a kernel for Xen dom0
   linuxPackages_latest_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }) linuxPackages_latest);
 
