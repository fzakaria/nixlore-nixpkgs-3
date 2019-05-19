From: "janaakhterov" <janaakhterov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install polybar with i3 support using `--arg i3Support`
Date: Sun, 19 May 2019 21:30:11 +0000
Message-ID: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724
X-GitHub-Login: janaakhterov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Setting the argument `i3Support` for polybar to true still builds package without i3 support. Perhaps I'm doing something wrong especially since I'm not that experienced with nix package manger, but after reading the manual and many many other related posts I thought this would work.

### Steps to reproduce
`nix-env --arg i3Support true -i polybar` then run `polybar -v` Result shows polybar not compiled with i3 support.

## Technical details
```$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2bayxk1f5nml5lqlc908qs24acipqnz9-nix-info
copying path '/nix/store/2bayxk1f5nml5lqlc908qs24acipqnz9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(daniel): `"nixpkgs-19.09pre178895.9ebc6ad944c"`
 - nixpkgs: `/home/daniel/.nix-defexpr/channels/nixpkgs````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61724
