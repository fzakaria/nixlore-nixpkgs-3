From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Sat, 29 Dec 2018 15:50:56 +0000
Message-ID: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an implementation of wireguard support using wg-quick config
generation.

This seems preferable to the existing wireguard support because
it handles many more routing and resolvconf edge cases than the
current wireguard support.

I'm aware that there are situations where you want the explicit control over wireguard provided by the existing networking.wireguard module but other distributions are also shipping wg-quick@.service units to make it very hard to do the wrong thing.

Our hand baked wireguard setups already diverge from wg-quick in significant ways and for the worse.
Wrong ipv6 routing and missing dns handling make it very easy to accidentally pass traffic past wireguard even if allowedIps is set to ::/0.

I'm not advocating to remove networking.wireguard but i would like to offer a way to get the "easy and secure  by default" behavior that wg-quick provides.

It also includes workarounds to make key files work.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53043
base-commit: f2462303502622d682b090edbf6d9f4a70e95d09
