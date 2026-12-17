From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/vmware-workstation: 25H2u1 -> 26H1u1
Date: Thu, 17 Dec 2026 22:41:52 +0000
Message-ID: <590704.c7823511743@nixpkgs.nixlore.dev>
In-Reply-To: <590704@nixpkgs.nixlore.dev>
References: <590704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590704#issuecomment-7823511743
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing this PR, first worked fine on top of 26.05, but it broke 3D acceleration as I moved to 26.11.

> Cause: VMware 26H1's renderer needs libstdc++, and the Nix build picked up an old copy that ships with ovftool. Your current Mesa drivers need a newer one (GLIBCXX_3.4.29 not found), so VMware finds no Vulkan devices and turns 3D off.

```
diff --git a/flakes/vmware-workstation/package.nix b/flakes/vmware-workstation/package.nix
index 2e03923..2f40cb1 100644
--- a/flakes/vmware-workstation/package.nix
+++ b/flakes/vmware-workstation/package.nix
@@ -236,6 +236,7 @@ stdenv.mkDerivation (finalAttrs: {
     for binary in "mksSandbox" "mksSandbox-debug" "mksSandbox-stats" "vmware-vmx" "vmware-vmx-debug" "vmware-vmx-stats"
     do
       patchelf \
+        --add-needed ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 \
         --add-needed ${libaio}/lib/libaio.so.1 \
         --add-needed ${vulkan-loader}/lib/libvulkan.so.1 \
         --add-needed ${alsa-lib}/lib/libasound.so \
```

(AI disclosure: used Claude Opus 5.5)
