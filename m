From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-index exits with an error
Date: Tue, 29 May 2018 23:15:33 +0000
Message-ID: <41229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41229
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hello, 
running the command `nix-index` from attribute nixos.nix-index (from unstable) exits with an error:
```console
$ nix-index
+ querying available packages
error: querying available packages failed
caused by: nix-env failed with error: nix-env failed with exit code 1:
error: attribute 'mesa' missing, at /nix/store/ahbvrkbap9rhwl67pdj4fyc3pvab9vs6-nixos-18.09pre140920.5b468ea6b1d/nixos/pkgs/development/haskell-modules/hackage-packages.nix:227767:10
```

### Steps to reproduce
```console
# nix-env -iA nixos.nix-index
[...]
# nix-index
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.11, NixOS, 18.09pre140920.5b468ea6b1d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre140920.5b468ea6b1d"`
 - channels(azazel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41229
