From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "lvm2: enable parallel building"
Date: Tue, 05 Nov 2019 09:22:39 +0000
Message-ID: <72823.patch.55160f6d401f@nixpkgs.nixlore.dev>
In-Reply-To: <72823@nixpkgs.nixlore.dev>
References: <72823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72823/commits/55160f6d401fd4f1412e46c8528648dcd8549602
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 494d2deebfc3bde363ca5fe0bb32ddf81a86e62d.

I am getting

```
gcc: error: ../../device_mapper/libdevice-mapper.a: No such file or directory
```
---
 pkgs/os-specific/linux/lvm2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index d5b451177325..c252962b3050 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -40,7 +40,8 @@ stdenv.mkDerivation {
         --replace /usr/bin/udevadm ${systemd}/bin/udevadm
     '';
 
-  enableParallelBuilding = true;
+  # gcc: error: ../../device_mapper/libdevice-mapper.a: No such file or directory
+  enableParallelBuilding = false;
 
   patches = stdenv.lib.optionals stdenv.hostPlatform.isMusl [
     (fetchpatch {
