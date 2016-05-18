From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim plugins have wrong hash
Date: Wed, 18 May 2016 21:12:29 +0000
Message-ID: <15547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15547
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many vim plugins have wrong hash on last unstable.
Probably due to 499195dfcffd9ab9063bd369bee0b85b7ef1f8ce

cc @garbas 
### Steps to reproduce

Some examples:

```
$ nix-shell -p vimPlugins.vim-airline -I nixpkgs=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz
...
removing `.git'...
output path ‘/nix/store/pq50wfn758crzz6m7lvqfh3z05d0i7mw-vim-airline-70c16f4’ has r:sha256 hash ‘0sa3my8jhslcrk81lfk8f32wnq1akxazxpxhjmiwmpws74kbibql’ when ‘1ib3rs0ysz41dxk4fmzjrha005adrrlya5bnb8cv1p1ny7ipny1d’ was expected
cannot build derivation ‘/nix/store/grxqvfsxn2c3xm60jp77h02a3kgs9a0g-vimplugin-vim-airline-2016-05-15.drv’: 1 dependencies couldn't be built
```

```
nix-shell -p vimPlugins.Syntastic -I nixpkgs=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz
removing `.git'...
output path ‘/nix/store/6qj1mgwxvfkd8hhikk62j70frwdvph6d-syntastic-c2c6a07’ has r:sha256 hash ‘1fkjq43rlacdpb5h6qvhpc4dpm0lrfzpa5kjv8m0irk4i635mzwg’ when ‘1b6wc3705n7pj93cf6cv2sazihqw11zq53a7slr646lcdx8r6d7f’ was expected
cannot build derivation ‘/nix/store/14p70y3dnav0i4m946y5igajycdqcx4n-vimplugin-Syntastic-2016-05-12.drv’: 1 dependencies couldn't be built
```
## Technical details
- Nixpkgs rev: d541e0dc1c05f5514bf30f8039e687adddb45616

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15547
