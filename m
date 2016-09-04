From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nilfs-utils: nilfs_cleanerd not started at boot
Date: Sun, 04 Sep 2016 20:13:54 +0000
Message-ID: <18302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18302
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Disk gets full since nilfs_cleanerd is not started during boot.
See original issue, #18169, related to this.
### Steps to reproduce

Start up system formatted with NILFS and run 'ps aux | grep nilfs' in order to verify that nilfs_cleanerd process is not running.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.03.1171.9cb194c (Emu)
- Nix version: (run `nix-env --version`)
  1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.03.1171.9cb194c"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18302
