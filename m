From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] imv: 3.1.2 -> 4.0.1
Date: Fri, 06 Sep 2019 08:11:34 +0000
Message-ID: <68190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68190
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update `imv` to version 4.0.1.  Changelog: https://github.com/eXeC64/imv/blob/a6deca0ad390d29ada6d72584a1be835a3913139/CHANGELOG#L4-L40

I kept the standard imv build, that produces both x11 and wayland versions.  We could also separate `imv` or/and add flags to enable which version is actually build to keep the dependency smaller.  Given however that the closure size decreased from `~140M` to `123M` I think it's okay for now as it is.

Also separated the stuff needed to build the manpage into `nativeBuildInputs`

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68190
base-commit: be9e7745f2205cd7aa384b2fb241f81d18bb6830
