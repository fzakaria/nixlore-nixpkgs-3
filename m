From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 18.03 manual error : mkfs.fat doesn't have -L flag
Date: Tue, 10 Apr 2018 08:33:53 +0000
Message-ID: <38674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38674
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

1/
The manual contains this command https://nixos.org/nixos/manual/
`# mkfs.fat -F 32 -L boot /dev/sda3`
but it should be 
`# mkfs.fat -F 32 -n BOOT /dev/sda3`

as mkfs.fat doesn't accept the -L flag and it will warn when using lowercase

2/ the manual recommands `# mount /dev/disk/by-label/nixos /mnt` but this gives "unknown filesystem type LVM2_member` for lvm

3/ it says to mount a drive in /mnt/boot but the folder doesn't exist

4/ apparently nixos-generate-config doesn't setup the root filesystem with LLVM:
"the fileSystems option does not specify your root file system"

Other propositions:
- Add useOSProber in the nixos-generate-config


I know nixos targets more advanced users but I guess this can still be improved

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38674
