From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Wed, 28 Nov 2018 19:24:04 +0000
Message-ID: <51025.c442572350@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-442572350
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this too on a freshly booted VBox OVA of nixos-unstable when I try my first nixos-rebuild.
Nothing special in my config, just the default `configuration.nix` of the demo VM + some keymap/locale/xserver resolution settings.

```shell
# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre159818.bac76e8a9ef (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

# nixos-rebuild boot
building Nix...
building the system configuration...
[...]
building '/nix/store/6jn1j9ryxrdvbi01nazakzx3s8yj5a8x-set-environment.drv'...
building '/nix/store/w4lrzblw5q2g747lnpkirkf24ddh9dib-nixos-19.03pre159472.80738ed9dc0.drv'...
chmod: cannot operate on dangling symlink '/nix/store/fas87vgv43ryxnmkilrkm0bg963rs7kx-nixos-19.03pre159472.80738ed9dc0/nixos'
builder for '/nix/store/w4lrzblw5q2g747lnpkirkf24ddh9dib-nixos-19.03pre159472.80738ed9dc0.drv' failed with exit code 1
building '/nix/store/h90ghh3jar3ng6dh7r8ids7rkza9nkk3-etc-profile.drv'...
cannot build derivation '/nix/store/ayhky4w3hvsn118f0169rv1wdzi216fj-local-cmds.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pfz685ixkdx9phny0iv9m610xqnicnz2-stage-2-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lvmbmv94mh5sn4swnximvnh74b7n3z2h-nixos-system-nixos-19.03pre159472.80738ed9dc0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lvmbmv94mh5sn4swnximvnh74b7n3z2h-nixos-system-nixos-19.03pre159472.80738ed9dc0.drv' failed

# echo $NIX_PATH
/root/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
```

All paths in my NIX_PATH points to an existing directory.
