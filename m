From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/grub: light grub by default, 150MB closure size reduction
Date: Fri, 29 Jun 2018 23:27:09 +0000
Message-ID: <42793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the default grub2 package has ZFS enabled and this was the one
that got used for NixOS and it's not being overridden, every NixOS user
gets the ZFS dependencies, even when they're not using ZFS at all.

This PR effectively removes 150MB from the system closure on a default minimal setup. Bringing the closure size for an empty `configuration.nix` from 1049MB to 903MB (tested with `nix path-info -S` of a `nix-build nixos -A config.system.build.toplevel`).

#### Can it break anything?
This switches `grub2` for `grub2_minimal` for NixOS. Since the latter is being defined like this https://github.com/NixOS/nixpkgs/blob/ad112ca0a48a25ba760a616a5eb18b85e0a82559/pkgs/top-level/all-packages.nix#L2833-L2835

and it's being overridden with `zfsSupport = true` when a ZFS filesystem is being used
https://github.com/NixOS/nixpkgs/blob/ad112ca0a48a25ba760a616a5eb18b85e0a82559/nixos/modules/system/boot/loader/grub/grub.nix#L12
(`grub2_light` for this PR), this can only break systems who relied on ZFS support using NixOS' non-fixed grub derivation propagated through here https://github.com/NixOS/nixpkgs/blob/ad112ca0a48a25ba760a616a5eb18b85e0a82559/nixos/modules/system/boot/loader/grub/grub.nix#L561-L567

Ping @aszlig @symphorien

###### Things done

I ran the NixOS test `installer.zfsroot` successfully. Also tried to run `installer.simpleUefiGrub`, but it failed for [some unrelated networking issue](https://gist.github.com/Infinisil/a20ff95ac0f7f436b178ae520f9a74f7).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42793
base-commit: 9137f83880a209b9e2e308b1a27486026e8aac4f
