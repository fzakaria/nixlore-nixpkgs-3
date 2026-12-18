From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.vmware: sign kernel modules
Date: Fri, 18 Dec 2026 05:01:26 +0000
Message-ID: <604063.patch.d7b5c2486529@nixpkgs.nixlore.dev>
In-Reply-To: <604063@nixpkgs.nixlore.dev>
References: <604063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604063/commits/d7b5c2486529440c82aea37be031def36182fdbe
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the same fix from
[linuxPackages.tbs](https://github.com/NixOS/nixpkgs/pull/600927)

- Before PR

```text
./result
└── lib
    └── modules
        └── 6.18.68
            └── misc
                ├── vmmon.ko
                └── vmnet.ko
````

- After PR:

```text
./result
└── lib
    └── modules
        └── 6.18.68
            └── misc
                ├── vmmon.ko.cer
                ├── vmmon.ko.xz
                ├── vmnet.ko.cer
                └── vmnet.ko.xz
```
---
 pkgs/os-specific/linux/vmware/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
index 37d7f43fc931..51d4c34ecd10 100644
--- a/pkgs/os-specific/linux/vmware/default.nix
+++ b/pkgs/os-specific/linux/vmware/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kernel,
   kmod,
+  kmodigest,
   gnugrep,
 }:
 
@@ -20,7 +21,9 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "pic" ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
+    kmodigest
+  ];
 
   enableParallelBuilding = true;
 
@@ -41,6 +44,14 @@ stdenv.mkDerivation {
     mkdir -p "$out/lib/modules/${kernel.modDirVersion}/misc"
   '';
 
+  postInstall = ''
+    find "$out/lib/modules/${kernel.modDirVersion}" -type f -name '*.ko' -print0 |
+      while IFS= read -r -d "" module; do
+        kmodigest "$module"
+        xz "$module"
+      done
+  '';
+
   meta = {
     description = "Kernel modules needed for VMware hypervisor";
     homepage = "https://github.com/mkubecek/vmware-host-modules";
