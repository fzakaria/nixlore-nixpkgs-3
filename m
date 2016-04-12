From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: support fuse mounts
Date: Tue, 12 Apr 2016 12:37:36 +0000
Message-ID: <14624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14624
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I successfully mounted my windows partitions (NTFS) following the steps i described below. However, when I try to generate config, to have my drives automatically mounted when I reboot, i get following error/warning (for each drive): 
warning: don't know how to emit ‘fileSystem’ option for FUSE filesystem ‘/mnt/nameofmydrive’
### Steps to reproduce
1. Create a directory of your preference, as /mnt/windows-partition
2. Mount the desired partition, say /dev/sdn5, in that directory:
   `$ mount /dev/sdn5`/mnt/windows-partition`
3. Run `nixos-generate-config`. It will update /etc/nixos/hardware-configuration.nix to match the new partition configuration (and configuration.nix stays untouched, unless you use the --force option).

P.S. I have ntfs-3g installed on my system.
## Technical details
- System: NixOS: 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre79453.32b7b00"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14624
