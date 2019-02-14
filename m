From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atom and atom-beta: undefined symbol udata_setCommonData_59
Date: Thu, 14 Feb 2019 21:58:26 +0000
Message-ID: <55789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55789
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`atom` and `atom-beta` fail to run on the latest unstable nixos channel. This happens both when installing as root and as a user.

### Steps to reproduce
```
nix-channel --list   # confirming that nixpkgs is https://nixos.org/channels/nixpkgs-unstable
nix-channel --update
nix-env -e atom atom-beta # clearing out any old builds of atom
nix-env -i atom atom-beta
atom # or run atom-beta
```
Error for `atom` is
```
$ atom
/nix/store/yjbprgsll2l3xacpf1gcy324wdl1vll8-atom-1.33.0/share/atom/atom --executed-from=/home/stites --pid=22685: symbol lookup error: /nix/store/yjbprgsll2l3xacpf1gcy324wdl1vll8-atom-1.33.0/share/atom/atom --executed-from=/home/stites --pid=22685: undefined symbol: udata_setCommonData_59
```
and for `atom-beta`:
```
$ atom-beta 
/nix/store/2i57p21j0hs2316745k1ymczp77v4rl3-atom-beta-1.34.0-beta0/share/atom-beta/atom --executed-from=/home/stites --pid=22771: symbol lookup error: /nix/store/2i57p21j0hs2316745k1ymczp77v4rl3-atom-beta-1.34.0-beta0/share/atom-beta/atom --executed-from=/home/stites --pid=22771: undefined symbol: udata_setCommonData_59
```

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.7, NixOS, 18.09.2137.168cbb39691 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2137.168cbb39691, nixos-18.09-18.09.2137.168cbb39691, nixos-unstable-19.03pre169108.36f31600749, nixpkgs-18.09-18.09.1814.33000fe7cab"`
 - channels(stites): `"nixos-18.09-18.09.2137.168cbb39691, nixpkgs-19.03pre169106.1a88aa9e0cd, nixpkgs-unstable"`
 - nixpkgs: `/home/stites/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55789
