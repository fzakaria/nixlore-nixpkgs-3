From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] EC2 instance connect support
Date: Sun, 11 Aug 2019 07:12:58 +0000
Message-ID: <66463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66463
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Amazon released [EC2 Instance Connect] that allows SSH authentication to be attached to Amazon's authentication system (IAM). They provide packages for Ubuntu and their first party linux. This is an implementation for NixOS.

A note about the implementation: it's a lot of shell scripting, where the scripts are written in a style where the majority (but not all!) of external commands are written with absolute paths. To make this work, these need to be rewritten somehow. I elected to replace the call sites with their resolved path by looking up the path in a constructed `lib.makeBinPath`. For the few that aren't absolute, I also added coreutils to the PATH in the wrapper.

[EC2 Instance Connect]: https://aws.amazon.com/about-aws/whats-new/2019/06/introducing-amazon-ec2-instance-connect/

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66463
base-commit: fba7d8e27fe8cd7edd7dd9ffee43ffbd14df3e51
