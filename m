From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] amazon-init: run userdata as a script if it starts with #!
Date: Fri, 23 Aug 2019 13:53:29 +0000
Message-ID: <67345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to boot an ec2 instance with the nix configuration in a git repository. My userdata is a short script that looks like:
```
#!/usr/bin/env nix-shell
#!nix-shell -p git -i bash

git clone ...
nixos-rebuild switch
```
I don't see another "escape hatch" that lets me do this. I did consider making a Nix userdata that configures a systemd unit that causes a second reconfiguration, but that's much more verbose. Considering the way userdata finds its way into cloudformation templates and similar, I wanted to keep it as short as possible.

The implementation is `isScript` was lifted from patch-shebangs.sh.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/67345
base-commit: 7126eedd4fe5bdd3f2f86551b1bfafe831693e36
