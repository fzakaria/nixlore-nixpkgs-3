From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nilfs-utils: nilfs_cleanerd not running due to 'error while loading shared libraries: libnilfs.so.0
Date: Wed, 31 Aug 2016 19:25:24 +0000
Message-ID: <18169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18169
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems my NILFS is not garbage collected. The other day I was not able to boot up my NixOS due to a full disk.

[root@nixos:/home/mikael]# nilfs_cleanerd /dev/mapper/cryptroot
nilfs_cleanerd: error while loading shared libraries: libnilfs.so.0:
cannot open shared object file: No such file or directory

If I set LD_LIBRARY_PATH, I am however able to start nilfs_cleanerd as
root.
### Steps to reproduce
1. Install nilfs-utils
2. Verify that nilfs_cleanerd is not running by ps aux | grep nilfs
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.03.1171.9cb194c (Emu)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.03.1171.9cb194c"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18169
