From: "allowthere" <allowthere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] caddy: 0.11.4 -> 1.0.0
Date: Tue, 18 Jun 2019 23:42:25 +0000
Message-ID: <63485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63485
X-GitHub-Login: allowthere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Caddy upgraded to 1.0.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ X ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ X ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested using `nixos-rebuild build-vm` (ran caddy, it starts).

Issues:

1. caddy -version returns `unknown`.
2. -env flag was renamed to -envfile.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63485
base-commit: adaf148273f023acc90f6991864aeddad7c8470d
