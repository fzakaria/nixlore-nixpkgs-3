From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape fails to build on nixos-unstable-small
Date: Tue, 19 Jun 2018 19:22:57 +0000
Message-ID: <42266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42266
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Inkscape fails on its build with the new commit (1f8f89d309eeebfe00b25c30cc9dca103f3d8b47) in nixos-unstable-small. However, it builds after I revert it.

https://pastebin.com/raw/0VnnPYRg contains the output which looks similar to https://hydra.nixos.org/build/76145336/nixlog/1.


### Steps to reproduce
```
git clone https://github.com/NixOS/nixpkgs.git tmp
cd tmp
git checkout a5cd4b26851
nix-build -A inkscape
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.49, NixOS, 18.09.git.b348421 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre143553.a5cd4b26851"`
 - channels(yin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42266
