From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot boot with LVM + LUKS
Date: Sun, 07 Jan 2018 11:44:49 +0000
Message-ID: <33565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33565
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a few disks on my computer and one of them has an LVM partition with one volume group containing one logical volume. This logical volume is LUKS encrypted containing ext4 file system. My other disks/partitions are LUKS (except /boot is not encrypted).

When I'm booting, I can enter passphrases to all my other LUKS partitions but the one inside LVM doesn't work

Here is a photo of the boot failure (note: labels are a bit different than in my below example):
https://matrix.org/_matrix/media/v1/download/matrix.org/JxNhHxGnRZenwUTWsTSqMovI

### Steps to reproduce

Maybe I should create steps for some virtual machine? Not sure how to do it. I'll provide rough sketch what I did:

- Create LVM partition in `fdisk`. Let's assume the created partition is `/dev/sda1`.
- Create physical volume: `pvcreate /dev/sda1`
- Create volume group: `vgcreate vg-nixos /dev/sda1`
- Create logical volume: `lvcreate -L 100%FREE -n lv-nixos vg-nixos`
- Create LUKS: `cryptsetup -y -v luksFormat /dev/vg-nixos/lv-nixos`
- Open LUKS: `cryptsetup open /dev/vg-nixos/lv-nixos luks-nixos`
- Create file system: `mkfs.ext4 -L nixos /dev/mapper/luks-nixos`

Then I mounted all file systems to correct locations, ran automatic hardware configuration and installed NixOS. When booting to my system, I got the error: `/dev/vg-nixos/lv-nixos doesn't exist or access denied`. It just times out.

Any ideas what is wrong?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

I'm not currently able to boot to my system. I can provide this information somehow if necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33565
