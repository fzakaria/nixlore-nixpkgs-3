From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xmonad --recompile is broken
Date: Sat, 24 Feb 2018 05:48:42 +0000
Message-ID: <35445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35445
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have the same problem as described in here : #25730 
I touched my `~/.xmonad/xmonad.hs` and now `xmonad` tries to recompile it everytime I login, and I get this error : 
```
$ xmonad --recompile 
Error detected while loading xmonad configuration file: /home/palo/.xmonad/xmonad.hs
Failed to load interface for ‘Data.Default.Instances.Containers’
There are files missing in the ‘data-default-instances-containers-0.0.1’ package,
try running 'ghc-pkg check'.
Use -v to see a list of the files searched for.

Please check the file for errors.

Warning: Missing charsets in String to FontSet conversion
```
Which is a bit annoying.
According to my git-history I changed my `xmonad.hs`  beginning of december 2017 (where everything was fine).

Of course I can't run `ghc-pkg check` because `/nix/store` is read only.
```
ghc-pkg: /nix/store/fd5vgah6xcwzy6xahlkl1xg637xy2n50-ghc-8.0.2/lib/ghc-8.0.2/package.conf.d/package.cache: you don't have permission to modify this file
```
 
### Steps to reproduce

`xmonad --recompile`

* [Here is my `x11` configuration](https://github.com/mrVanDalo/nixos-config/blob/master/x11.nix#L12)
* [Here is my `xmonad.hs`](https://github.com/mrVanDalo/dot_files/blob/master/xmonad/xmonad.hs)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.82, NixOS, 17.09.3031.d09e425aea3 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3031.d09e425aea3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35445
