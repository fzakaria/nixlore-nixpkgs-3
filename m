From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/generate-config: Btrfs mounts aren't bind mounts
Date: Fri, 29 Aug 2014 21:54:26 +0000
Message-ID: <3867.patch.a0178a0fc8ce@nixpkgs.nixlore.dev>
In-Reply-To: <3867@nixpkgs.nixlore.dev>
References: <3867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3867/commits/a0178a0fc8ce249c5343b758ba0ef8ef629f44ea
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we detect any mount points which use the same device but
exist inside of other mount points as bind mounts. This works for
filesystems which are only ever mounted from a device a single time.
However, btrfs contains subvolumes, which are separate filesystem
entities within the same device. These subvolumes are potentially
mounted inside of other mounts for the same btrfs device. Therefore, the
generate config script detects these as bind mounts and breaks the
mountpoint.

Since btrfs is designed to handle many mountpoints for the same device,
it also internally allows you to mount the same device many times. It
even allows you to mount a subvolume or root volume multiple times
within the same filesystem tree. Therefore, it is okay to treat a bind
mount as a regular btrfs mount as it will achieve the same effect.

This patch changes the behavior to simply generate normal entries for
all btrfs mounts, regardless of whether they are bind mounts or not.
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index cabdb09ec9c1..175532df587e 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -310,7 +310,9 @@ foreach my $fs (read_file("/proc/self/mountinfo")) {
     next if $mountPoint eq "/nix/store" && (grep { $_ eq "rw" } @superOptions) && (grep { $_ eq "ro" } @mountOptions);
 
     # Maybe this is a bind-mount of a filesystem we saw earlier?
-    if (defined $fsByDev{$fields[2]}) {
+    # BTRFS is a special case since regular btrfs mounts can work as bind mounts
+    # If we try to detect bind mounts on BTRFS, we potentially break subvolumes
+    if ($fsType ne "btrfs" && defined $fsByDev{$fields[2]}) {
         my $path = $fields[3]; $path = "" if $path eq "/";
         my $base = $fsByDev{$fields[2]};
         $base = "" if $base eq "/";
