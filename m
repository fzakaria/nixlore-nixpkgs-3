From: "kmcopper" <kmcopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [19.09] openvswitch: 2.5.6 -> 2.5.9 and backports
Date: Tue, 26 Nov 2019 09:17:17 +0000
Message-ID: <74256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74256
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Allows using a significantly newer version of openvswitch from the unstable channel. Bumps the release channel to bugfix 2.5.9 of openvswitch. I intend to maintain the stable branch along with the unstable branch along with netixx. I've tested this pretty extensively backporting the working patch to 19.09 and running it for maybe a week or so at this point and it works quite well both on the LTS channel and going from the LTS channel to the latest channel if it's selected.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @netixx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74256
base-commit: 2258326f263c3d09d921c9a780ad366b523fdc4a
