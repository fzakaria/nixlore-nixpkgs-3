From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] nixos/netboot: fix build
Date: Mon, 21 Dec 2026 21:34:02 +0000
Message-ID: <605724.patch.e47e30230afb@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/e47e30230afb579dc041d4a852c97ce295f8fdcd
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeInitrdNG` tries to [default this symlinks argument to `{}`](https://github.com/NixOS/nixpkgs/blob/d1500c6f1c515db171197cc41d204d4b8a957cc1/pkgs/build-support/kernel/make-initrd-ng.nix#L56).

However, `callPackage` instead injects the `symlinks` *package* (`pkgs/by-name/sy/symlinks/package.nix`), which gives this funky error (note symlinks-1.4.3 in the output):

```console
$ nix-build ./nixos/release.nix -A netboot.x86_64-linux
these 2 derivations will be built:
  /nix/store/s30f3nyvnk1qvyilmrprlqk4iy2137wy-initrd.drv
  /nix/store/h2hz66zq7rhy5fjbilxhlkihn8xb1cla-netboot.drv
building '/nix/store/s30f3nyvnk1qvyilmrprlqk4iy2137wy-initrd.drv'...
Error: failed to parse JSON '{"contents":[{"source":"/nix/store/gs33mnvg37mysch9j00dq9qky75h34zq-squashfs.img","target":"/nix-store.squashfs"}],"symlinks":"/nix/store/rvf31793s5krppaplmfb0b1gjnzkfc1i-symlinks-1.4.3"}
' in "/dev/fd/63"

Caused by:
    invalid type: string "/nix/store/rvf31793s5krppaplmfb0b1gjnzkfc1i-symlinks-1.4.3", expected a map at line 1 column 186

Location:
    src/main.rs:326:60
error: Cannot build '/nix/store/s30f3nyvnk1qvyilmrprlqk4iy2137wy-initrd.drv'.
```

This was broken in https://github.com/nixos/nixpkgs/commit/3f1259cfc05f3c961aea27bc3bc79345aad69647 when `pkgs/build-support/kernel/make-initrd-ng.nix` gained this `symlinks` argument.

I've audited nixpkgs and there's only one other place where we call
`makeInitrdNG`, and it already passes the `symlinks` argument:
<https://github.com/NixOS/nixpkgs/blob/d1500c6f1c515db171197cc41d204d4b8a957cc1/nixos/modules/system/boot/systemd/initrd.nix#L175>
---
 nixos/modules/installer/netboot/netboot.nix  | 2 ++
 pkgs/build-support/kernel/make-initrd-ng.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 6e589f6cde3d..e2e0fd78d177 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -105,6 +105,8 @@ with lib;
           target = "/nix-store.squashfs";
         }
       ];
+
+      symlinks = { };
     };
 
     system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" ''
diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
index 9c749d9b08a5..50cdad38f4a5 100644
--- a/pkgs/build-support/kernel/make-initrd-ng.nix
+++ b/pkgs/build-support/kernel/make-initrd-ng.nix
@@ -53,7 +53,7 @@ in
 
   # Attribute set of { "/path" = "target"; } symlinks to create as is,
   # e.g. relative symlinks that do not point into the nix store.
-  symlinks ? { },
+  symlinks,
 
   # List of uncompressed cpio files to prepend to the initramfs. This
   # can be used to add files in specified paths without them becoming
