From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dell-command-configure: init at 4.2.0 with module
Date: Fri, 10 Apr 2020 18:44:59 +0000
Message-ID: <84926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84926
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
My motivation here was configuring UEFI/BIOS settings on Dell laptops without rebooting (specifically I wanted to avoid the touchscreen UEFI my XPS 13 has).

I am not confident that the module (specifically the use of `activationScripts`) is the best way to do what's needed. `cctk` has no way of specifying where the configuration file is and I couldn't really find a convenient precedent in the nixpkgs repository. Would appreciate help or hints on whether it's possible to improve this!

The package I wrote matches the way Dell distributes it, but if Openmanage was packaged for Nix, it would make sense to turn `srvadmin-hapi` into a dependency, and turn the module into a general `openmanage` module as all related services use the same configuration path. This felt like an ok approach considering the dependency is entirely unusable outside of it right now, and this meets the requirements.

If a test for this kind of package is relevant, I would be happy to write one! I'm unsure as to what the best way towards it is though. As this service depends on hardware access, the extent of the test would be running `cctk --Version` really.

The package also requires that a UEFI setting be disabled ahead of time (SMM Security Mitigation). I'm not sure if this is something that should be mentioned to the user during installation, or put somewhere in the module description, etc.

Hope the description helps with reviewing :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84926
base-commit: 6817991464d89c7ac350275915d63f520d8829b8
