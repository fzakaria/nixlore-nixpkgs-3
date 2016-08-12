From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BCC tries to link against wrong kernel
Date: Fri, 12 Aug 2016 03:15:49 +0000
Message-ID: <17683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17683
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The installed BCC scripts complain "no such file or directory" because they are looking in `uname -r` in the kernel source derevation. The trouble is, I'm installing BCC from nixpkgs on a NixOS system, so in this case, the source package is for 4.4.16 and I have 4.4.14 installed, resulting in:

chdir(/nix/store/kkzdps9f5b5siil7d4xa9jdy94kawvk1-linux-4.4.16-dev/lib/modules/4.4.14/source): No such file or directory
### Steps to reproduce
```
Install NixOS
nix-env -iA linuxPackages.bcc
fileslower 
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  `16.03.1189.96097f1 (Emu)`
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.03.1189.96097f1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17683
