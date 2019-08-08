From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: enable overriding configuration.nix
Date: Thu, 08 Aug 2019 13:26:49 +0000
Message-ID: <66327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66327
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm writing a custom NixOS installation ISO image for installing various machines. The image contains an interactive script that performs an automatic installation. After asking which disk to install to it will partition the disk, format the filesystems, mount them and then it will call `nixos-generate-config` to generate the initial `/etc/nixos/configuration.nix`. I would like to automatically set some things in this initial configuration like enabling SSH, setting `users.users.root.openssh.authorizedKeys.keyFiles` and maybe some more settings. I could of course patch or overwrite `/etc/nixos/configuration.nix` but that could destroy potentially useful stuff like the `$bootLoaderConfig`. Overriding it in NixOS would be safer.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @edolstra @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66327
base-commit: cacc355f617beb7de6c92f8533fd513c9ee4a257
