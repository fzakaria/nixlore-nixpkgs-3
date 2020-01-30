From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Thu, 30 Jan 2020 08:50:34 +0000
Message-ID: <78827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

This is the result of various attempts to improve the Azure support in nixpkgs.
In particular:
* add a `diskSize` option
* enable `boot.growPartition` so that `/` is expanded when it boots in Azure
* add a pair of scripts that make it easy to see how to:
   1. build a custom image and upload it as a disk, then create a re-usable image from it
   2. boot a VM from the image

Compared to previous attempts, I do not try to change any of the in-tree references to existing Azure images. In my opinion, they're all old enough and unsupported or non-functional that they should be removed. I don't think we have the necessary maintainership to try to have "release"-quality Azure images. Instead, NixOS and NixOps users should build their own (bootstrap) images.

Demo:
[![asciicast](https://asciinema.org/a/euXb9dIeUybE3VkstLWLbvhmp.svg)](https://asciinema.org/a/euXb9dIeUybE3VkstLWLbvhmp)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78827
base-commit: ede6944f4f4b8e6e363a3fcf37b3b8ef4c873783
