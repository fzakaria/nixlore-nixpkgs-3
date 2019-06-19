From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using Virtualbox 6 (unstable) in 19.03
Date: Wed, 19 Jun 2019 20:51:20 +0000
Message-ID: <63535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63535
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My goal is to get `VirtualBox 6` in nixos `19.03`.

I have this in my `configuration.nix`:
```nix
{ config, pkgs, lib, ... }:
let
  unstable = import <nixpkgs-unstable> {};
in
{
  boot.kernelPackages = pkgs.linuxPackages_5_1;

  virtualisation.virtualbox = {
    host.enable = true;
    host.enableExtensionPack = true;
    host.package = unstable.virtualbox;
  };
}
```
my channels:
```bash
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-19.03
nixos-hardware https://github.com/NixOS/nixos-hardware/archive/master.tar.gz
nixpkgs-unstable https://nixos.org/channels/nixpkgs-unstable
```
But it fails when doing `nixos-rebuild switch`:
```bash
$ sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/ygv9b01jw63bzz4j9pgrspqwv0gjxpcf-system-path.drv
  /nix/store/4hmv17c02kk6p3npc17gwx854vbhh0f7-dbus-1.drv
  /nix/store/61dw82dljkrryq5mcz73d7xcxjy69jnj-unit-accounts-daemon.service.drv
  /nix/store/6731kggilb9apzw7g20wwyp00p54k0ji-virtualbox-modules-6.0.8-5.1.11.drv
  /nix/store/7h47aimcf1xj6xnajzxl7qablpifd3q4-unit-systemd-fsck-.service.drv
  /nix/store/shqn9sk6qwsfqr1q3fkzqsc0n1zanng4-kernel-modules.drv
  /nix/store/7i5cns5w6lbz1d946bf3gzs4qs0hqczx-kernel-modules-shrunk.drv
  /nix/store/cna6kfb0szdb4agrlf8k6igiwmnbar7p-unit-dbus.service.drv
  /nix/store/8cdbzw4lh1bcvxhyvr9ihnggj7ykqlwg-user-units.drv
  /nix/store/a7155g8rqx2zwc9kv9dws97g5qlwv6dw-stage-1-init.sh.drv
  /nix/store/g7pyrcm2x70k4sks2wydjj8ci9w9k02j-unit-dbus.service.drv
  /nix/store/ms623zlf9n0dw9ddlfh1qvpc3qmyz6gy-initrd.drv
  /nix/store/khmkaxslw328l4h53pcn3730r2y231rx-unit-polkit.service.drv
  /nix/store/xc95agpgzp19rhafjaf27gjzmhgrjhvy-system-units.drv
  /nix/store/nmdc7p7j0hpasp82mikvnbyqdsxh1a9a-etc.drv
  /nix/store/ig2g107q3ywss08pxm6aq524g1rw7cak-nixos-system-gurke-19.03.172921.d77e3bd6613.drv
building '/nix/store/ygv9b01jw63bzz4j9pgrspqwv0gjxpcf-system-path.drv'...
building '/nix/store/6731kggilb9apzw7g20wwyp00p54k0ji-virtualbox-modules-6.0.8-5.1.11.drv'...
unpacking sources
unpacking source archive /nix/store/g6r9qn2x0kjjhrz4j8wkc8l2crrh46gx-virtualbox-6.0.8-modsrc
source root is virtualbox-6.0.8-modsrc
patching sources
applying patch /nix/store/r3liap9h7si2hw8rl5ziqd34076m5hgy-fix_kerndir.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/vboxdrv/Makefile.include.header b/vboxdrv/Makefile.include.header
|index 8df1eb4d25..5a3e5604e7 100644
|--- a/vboxdrv/Makefile.include.header
|+++ b/vboxdrv/Makefile.include.header
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 17
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/vboxnetadp/Makefile.include.header b/vboxnetadp/Makefile.include.header
|index 8df1eb4d25..5a3e5604e7 100644
|--- a/vboxnetadp/Makefile.include.header
|+++ b/vboxnetadp/Makefile.include.header
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 29
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/vboxnetflt/Makefile.include.header b/vboxnetflt/Makefile.include.header
|index 8df1eb4d25..5a3e5604e7 100644
|--- a/vboxnetflt/Makefile.include.header
|+++ b/vboxnetflt/Makefile.include.header
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 41
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/vboxpci/Makefile.include.header b/vboxpci/Makefile.include.header
|index 8df1eb4d25..5a3e5604e7 100644
|--- a/vboxpci/Makefile.include.header
|+++ b/vboxpci/Makefile.include.header
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
builder for '/nix/store/6731kggilb9apzw7g20wwyp00p54k0ji-virtualbox-modules-6.0.8-5.1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/shqn9sk6qwsfqr1q3fkzqsc0n1zanng4-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ig2g107q3ywss08pxm6aq524g1rw7cak-nixos-system-gurke-19.03.172921.d77e3bd6613.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ig2g107q3ywss08pxm6aq524g1rw7cak-nixos-system-gurke-19.03.172921.d77e3bd6613.drv' failed
```
What could be wrong?

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.11, NixOS, 19.03.172921.d77e3bd6613 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(felix): `"nixpkgs-19.09pre182971.a1dd419c1ff"`
 - channels(root): `"nixos-19.03.172921.d77e3bd6613, nixos-hardware, nixpkgs-unstable-19.09pre182717.b58ada326aa"`
 - nixpkgs: `/home/felix/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63535
