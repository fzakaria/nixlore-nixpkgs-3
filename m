From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atom: broken dependencies with nixpkgs-master
Date: Wed, 13 Apr 2016 14:23:12 +0000
Message-ID: <14660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14660
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After a `nixos-rebuild switch -I nixpkgs=~/dev/nixpkgs`, Atom no longer works and complains with the following error message:

```
/nix/store/r7pij9zh7jpnqkavwrv11ymww99jb33n-atom-1.6.2/share/atom/atom: error while loading shared libraries: libfontconfig.so.1: cannot open shared object file: No such file or directory
```

Note that running `nixos-rebuild switch` again the current version of `nixos-unstable-small` works just fine. (which is https://nixos.org/releases/nixos/unstable-small/nixos-16.09pre80416.9d0e57b//nixexprs.tar.xz)
This does not seem to be related to Atom itself, since it has not changed.
### Steps to reproduce
- Checkout master (I am at 18a6403c5964b90abbfe33d18472c2ebed31eb90)
- `nixos-rebuild switch -I nixpkgs=~/dev/nixpkgs`
- Run Atom
## Technical details
- System: 16.09.git.18a6403 (Flounder)
- Nix version: nix-env (Nix) 1.12pre4523_3b81b26
- Nixpkgs version: "16.09pre80416.9d0e57b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14660
