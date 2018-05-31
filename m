From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix no longer loads channel or cache
Date: Thu, 31 May 2018 12:19:46 +0000
Message-ID: <41312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41312
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
nix on master seems to no longer be able to download channel information

### Steps to reproduce
```bash
λ nix-channel --add https://nixos.org/channels/nixos-unstable unstable
λ nix-channel --update
warning: unable to download 'https://nixos.org/channels/nixos-unstable': Timeout was reached (28); retrying in 349 ms
warning: unable to download 'https://nixos.org/channels/nixos-unstable': Timeout was reached (28); retrying in 515 ms
warning: unable to download 'https://nixos.org/channels/nixos-unstable': Timeout was reached (28); retrying in 1065 ms
warning: unable to download 'https://nixos.org/channels/nixos-unstable': Timeout was reached (28); retrying in 2793 ms
error: unable to download 'https://nixos.org/channels/nixos-unstable': Timeout was reached (28)
```
Note that it has nothing to do with my Internet connection:
```bash
λ curl -L https://nixos.org/channels/nixos-unstable
<html><head><title>nixos-unstable release nixos-18.09pre140920.5b468ea6b1d</title></head><body><h1>nixos-unstable release nixos-18.09pre140920.5b468ea6b1d</h1><p>Released on 2018-05-27 22:16:32 from <a href='https://github.com/NixOS/nixpkgs-channels/commits/5b468ea6b1d8d243847a05bdf5603e8abdfd7b4e'>Git commit <tt>5b468ea6b1d8d243847a05bdf5603e8abdfd7b4e</tt></a> via <a href='https://hydra.nixos.org/eval/1459044'>Hydra evaluation 1459044</a>.</p><table>
[...]
```
This generation of mine from two days ago works just fine:
```bash
λ ls -la /nix/var/nix/profiles/system-194-link 
lrwxrwxrwx 88 root 30 May 10:54 /nix/var/nix/profiles/system-194-link -> /nix/store/shcl3hnyn27275h5d4xqwhjq6php5cxc-nixos-system-nixus-desktop-18.09.git.bbfd8e4
```
## Technical details

Can't run `nix-shell -p nix-info --run "nix-info -m"` successfully :)
```bash
λ nix-shell -p nix-info --run "nix-info -m"
warning: unable to download 'https://cache.nixos.org/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw.narinfo': Timeout was reached (28); retrying in 302 ms
warning: unable to download 'https://cache.nixos.org/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw.narinfo': Timeout was reached (28); retrying in 604 ms
warning: unable to download 'https://cache.nixos.org/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw.narinfo': Timeout was reached (28); retrying in 1242 ms
warning: unable to download 'https://cache.nixos.org/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw.narinfo': Timeout was reached (28); retrying in 2356 ms
warning: unable to download 'https://cache.nixos.org/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw.narinfo': Timeout was reached (28); retrying in 4133 ms
warning: unable to download 'https://cache.nixos.org/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw.narinfo': Timeout was reached (28); retrying in 9319 ms
warning: unable to download 'https://cache.nixos.org/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw.narinfo': Timeout was reached (28); retrying in 18044 ms
error: unable to download 'https://cache.nixos.org/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw.narinfo': Timeout was reached (28)

```
I just did a `nixos-rebuild boot --upgrade -I ${HOME}/dev/nixpkgs` from a git checkout on master @ f0ac0065367806090039edd46459c7fdf0beda65

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41312
