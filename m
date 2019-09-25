From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfsStable: don't throw
Date: Wed, 25 Sep 2019 05:03:19 +0000
Message-ID: <69400.patch.49d59288ad4a@nixpkgs.nixlore.dev>
In-Reply-To: <69400@nixpkgs.nixlore.dev>
References: <69400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69400/commits/49d59288ad4a0f2a6ae9d40788cf5b36f18f6fc9
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kernel packages get evaluated because of mergeEqualOption. The current
throw prevents from installing 5.3. I replaced it with a warning
instead.

x:371:8:
while evaluating anonymous function at /home/teto/nixpkgs/lib/options.nix:110:23, called from /home/teto/nixpkgs/lib/options.nix:110:10:
while evaluating the attribute 'zfsStable' at /home/teto/nixpkgs/pkgs/os-specific/linux/zfs/default.nix:152:3:
while evaluating 'common' at /home/teto/nixpkgs/pkgs/os-specific/linux/zfs/default.nix:20:12, called from /home/teto/nixpkgs/pkgs/os-specific/linux/zfs/default.nix:152:15:
Linux v5.3 is not yet supported by zfsonlinux v0.8.1.
Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable.
---
 pkgs/os-specific/linux/zfs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 1b9b5a3ba515..35cfc4497855 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -26,10 +26,11 @@ let
     if buildKernel &&
       (incompatibleKernelVersion != null) &&
         versionAtLeast kernel.version incompatibleKernelVersion then
-       throw ''
+       warn ''
          Linux v${kernel.version} is not yet supported by zfsonlinux v${version}.
          ${stdenv.lib.optionalString (!isUnstable) "Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable."}
        ''
+       null
     else stdenv.mkDerivation {
       name = "zfs-${configFile}-${version}${optionalString buildKernel "-${kernel.version}"}";
 
