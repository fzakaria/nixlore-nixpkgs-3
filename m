From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild build-vm` should use `allowSubstitutes = false` to avoid hitting cache.nixos.org
Date: Fri, 09 Nov 2018 17:29:45 +0000
Message-ID: <50039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50039
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Here (and maybe in other places):

https://github.com/NixOS/nixpkgs/blob/05a75a40e6954a4657be353b8358ba4e3686dbf1/nixos/modules/virtualisation/qemu-vm.nix#L539

… there should also be `allowSubstitutes = false`, to avoid hitting cache.

Slightly related: https://github.com/NixOS/nix/issues/2529.

/cc @domenkozar @7c6f434c @vcunat @LnL7 

Because it’s not there, when playing with `nixos-rebuild build-vm` offline, this happens:

```
instantiated 'closure-info' -> '/nix/store/9xwwh9b7xd2mqngyzjq4y7van3vbir94-closure-info.drv'
instantiated 'run-nixos-vm' -> '/nix/store/fbj69cq82m2dilbw8ivn290m5ff2gcqf-run-nixos-vm.drv'
instantiated 'nixos-vm' -> '/nix/store/ffikf6bia1iv6hmjbmdmd2wm0vsgq9zn-nixos-vm.drv'
querying info about '/nix/store/ndl4qxkr64sr58gmzni8081ihyy907am-nixos-vm' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo'...
warning: unable to download 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo': Couldn't resolve hosts
warning: unable to download 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo': Couldn't resolve hosts
warning: unable to download 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo': Couldn't resolve hosts
warning: unable to download 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo': Couldn't resolve hosts
warning: unable to download 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo': Couldn't resolve hosts
warning: unable to download 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo': Couldn't resolve hosts
warning: unable to download 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo': Couldn't resolve hosts
error: unable to download 'https://cache.nixos.org/ndl4qxkr64sr58gmzni8081ihyy907am.narinfo': Couldn't resolve host n)
```

### Steps to reproduce

1. Change `/etc/nixos/configuration.nix`
1. Go offline.
1. Run `nixos-rebuild build-vm`


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.131, NixOS, 18.03.133280.862fb5215f0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(m): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50039
