From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Wed, 31 Jan 2018 22:41:21 +0000
Message-ID: <34409.c362095780@nixpkgs.nixlore.dev>
In-Reply-To: <34409@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#issuecomment-362095780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following:

```nix
{ lib, config, pkgs, fetchgit, ... }:
{
  users.users.root.initialPassword = "root";
  systemd.services."serial-getty@ttyS0".enable = true;
  networking.firewall.enable = false;
}
```

```console
$ nixos-rebuild -I nixos-config=./test-vm.nix build-vm-with-bootloader
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/6z05y9a1bqi5n51rxc2pmcz2bqr584w2-nixos-boot-disk.drv
  /nix/store/h70k8wn3b5rn3r066lwdaq4fpkdyhq7a-run-nixos-vm.drv
  /nix/store/b6sg27fqhw32ll7fb7rp2al0xy27jjya-nixos-vm.drv
building '/nix/store/6z05y9a1bqi5n51rxc2pmcz2bqr584w2-nixos-boot-disk.drv'...
Formatting '/nix/store/z0l74v7na2027xbfdq6anci097vjp33s-nixos-boot-disk/disk.img', fmt=qcow2 size=41943040 cluster_size=65536 lazy_refcounts=off refcount_bits=16
QEMU 2.11.0 monitor - type 'help' for more information
(qemu) qemu-system-x86_64: -serial pty: char device redirected to /dev/pts/0 (label serial0)
builder for '/nix/store/6z05y9a1bqi5n51rxc2pmcz2bqr584w2-nixos-boot-disk.drv' failed with exit code 1
cannot build derivation '/nix/store/h70k8wn3b5rn3r066lwdaq4fpkdyhq7a-run-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b6sg27fqhw32ll7fb7rp2al0xy27jjya-nixos-vm.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b6sg27fqhw32ll7fb7rp2al0xy27jjya-nixos-vm.drv' failed
```

The same error happens on current master. 
So I assume there are also some other command line arguments that changed beside the ones you apparently fixed.
How can I test your pull request?
