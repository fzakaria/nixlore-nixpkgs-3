From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env fails in chroot if nix.useSandbox = true
Date: Mon, 07 Jan 2019 16:36:51 +0000
Message-ID: <53576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53576
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nix-env` fails with `error: cloning builder process: Operation not permitted` when executed in a chroot (with `nixos-enter` in particular).

I'm aware that `clone(2)` is supposed to fail with `EPERM` when using `CLONE_NEWUSER`, which is what the builder is doing. But calling `nix-env` in a chroot seems like a legitimate use case to me.

### Steps to reproduce
```
$ mkdir /tmp/foo
$ NIXOS_CONFIG=/etc/nixos/configuration.nix nixos-install --root /tmp/foo/ --no-bootloader --no-root-passwd --no-bootloader --system /nix/var/nix/profiles/system
$ mkdir /tmp/foo/tmp
$ nixos-generate-config --root /tmp/foo
```
Add
```
  boot.loader.grub.devices = [ "/dev/vda" ];
  fileSystems."/" =
    { device = "foo";
      fsType = "foo";
    };
```
to `/tmp/foo/etc/nixos/hardware-configuration.nix`
```
# nixos-enter --root /tmp/foo -c "/run/current-system/sw/bin/nix-env --substituters '' -p /nix/var/nix/profiles/system -f '<nixpkgs/nixos>' --set -A system"
[...]
error: cloning builder process: Operation not permitted
error: unable to start build process
```
The problem does not arise when `--option sandbox false` is passed to `nix-env`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 18.09.1834.9d608a6f592 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1834.9d608a6f592"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53576
