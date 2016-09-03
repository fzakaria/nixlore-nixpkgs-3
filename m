From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openconnect doesn't set default route
Date: Sat, 03 Sep 2016 11:48:07 +0000
Message-ID: <18253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18253
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that openconnect doesn't set default route through tun0.
### Steps to reproduce

Start openconnect with the following options:

openconnect --authgroup=MyGroup --user=auser https://server.local
route
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.03.1271.546618c (Emu)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

nix-instantiate --eval openconnect -A lib.nixpkgsVersion
error: getting status of ‘/root/openconnect’: No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18253
