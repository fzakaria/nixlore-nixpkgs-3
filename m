From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Tue, 18 Sep 2018 12:27:32 +0000
Message-ID: <46765.c422371765@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#issuecomment-422371765
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed in an strace log that it was failing to load `/opt/amdgpu/share/libdrm/amdgpu.ids`.  So I added more disgusting hacks to help it find it:

```diff
diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
index ed60aad1047..3f65ae9a1ee 100644
--- a/nixos/modules/hardware/video/amdgpu-pro.nix
+++ b/nixos/modules/hardware/video/amdgpu-pro.nix
@@ -48,6 +48,7 @@ in
       mkdir -p /run/lib
       ln -sfn ${package}/lib ${package.libCompatDir}
       ln -sfn ${package} /run/amdgpu-pro
+      ln -sfn ${package} /run/amdgpu
     '' + optionalString opengl.driSupport32Bit ''
       ln -sfn ${package32}/lib ${package32.libCompatDir}
     '';
diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
index f96a08ed426..0ee9d83b830 100644
--- a/pkgs/os-specific/linux/amdgpu-pro/default.nix
+++ b/pkgs/os-specific/linux/amdgpu-pro/default.nix
@@ -138,6 +138,11 @@ in stdenv.mkDerivation rec {
   '' + ''
     popd
 
+  '' + optionalString (!libsOnly) ''
+    pushd opt/amdgpu
+    cp -r share/libdrm $out/share
+    popd
+
   '' + optionalString (!libsOnly)
     (concatMapStrings (m:
       "install -Dm444 usr/src/amdgpu-${build}/${m}.xz $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/gpu/drm/${m}.xz\n") modules)
@@ -165,6 +170,9 @@ in stdenv.mkDerivation rec {
     for lib in dri/amdgpu_dri.so libdrm_amdgpu.so.1.0.0 libgbm.so.1.0.0 libkms.so.1.0.0 libamdocl${bitness}.so; do
       perl -pi -e 's:/opt/amdgpu-pro/:/run/amdgpu-pro/:g' "$out/lib/$lib"
     done
+    for lib in libdrm_amdgpu.so.1.0.0; do
+      perl -pi -e 's:/opt/amdgpu/:/run/amdgpu/:g' "$out/lib/$lib"
+    done
     substituteInPlace "$out/share/vulkan/icd.d/amd_icd${bitness}.json" --replace "/opt/amdgpu-pro/lib/${libArch}" "$out/lib"
   '' + optionalString (!libsOnly) ''
     for lib in libglamoregl.so; do
```

It didn't fix the assert though.  amdgpu.ids just looks like human readable names for GPUs.

The actual assert message I'm getting is:

> /usr/include/xorg/privates.h:122: dixGetPrivateAddr: Assertion `key->initialized' failed.

Which is probably a result of:

> AMDGPU(0): Failed to initialize glamor.

I didn't see anything else in the strace logs that looked like it might be failing due to hardcoded paths.
