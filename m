From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] localtime: use upstream unit, fix polkit rules
Date: Sun, 16 Jun 2019 11:57:58 +0000
Message-ID: <63204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63204
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #55288.

`localtime`'s systemd unit and polkit rules weren't being installed since ed473e661533d04d3ed212be837346430c73cc88, which moves it to using `buildGoPackage`. This caused two issues:
- We weren't using `make install`, so we weren't installing all the build products to the output at all.
- `buildGoPackage` puts the `bin` output first, so the bare package references in the module were getting the `bin` output rather than the `out` output, and so wouldn't see the polkit rules anyway.

This PR fixes those issue.s

Along the way, I made us actually use the upstream unit, which works fine in my testing. With these changes and the recent geoclue changes, localtime now actually works on my system.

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
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63204
base-commit: 32a992af8bd3f838114427d3ec0b3035193d88c7
