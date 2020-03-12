From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wpsoffice: 11.1.0.9080 -> 11.1.0.9126
Date: Thu, 12 Mar 2020 13:58:30 +0000
Message-ID: <82408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82408
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update wpsoffice

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

# Help wanted

The application generally works, but with following problems:
1. Open `Settings` and `Skin Center`, which will execvp `./result/opt/kingsoft/wps-office/office6/promecefpluginhost`, silently fails and exit.
2. Using `wpp` to open some `.ppt` files crashes without error messages;
3. `et` does not display CJK words correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82408
base-commit: ea8efb20a75b56284ecb8bc0d1d4cb9acc202620
