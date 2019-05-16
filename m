From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] nixos/lxd-container.nix: init
Date: Thu, 16 May 2019 04:20:34 +0000
Message-ID: <61583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61583
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #43781

Add an LXD-based container. Based on some documentation found here:

https://github.com/lxc/lxd/blob/master/doc/image-handling.md

It’s very close to the lxc container image, but with the toplevel in
rootfs/ and some meta information in metadata.yaml. I took some basic
info from the NixOS configuration for this. My main use case is
getting a Chrome OS laptop setup with Crostini.

Eventually, I want to try to get this in some image registries like
https://us.images.linuxcontainers.org/, but they don’t appear to have
any process for including new distros. I’ve opened an issue here:

https://github.com/lxc/lxc-ci/issues/38

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61583
base-commit: 67dc6319cf3006fa8f4f0579893164946f79edbf
