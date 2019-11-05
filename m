From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Tue, 05 Nov 2019 22:08:02 +0000
Message-ID: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built without [nedge](https://www.ntop.org/products/traffic-analysis/ntopng-edge/).

* add readline80 for building `third-party/lua-5.3.5`
* add mariadb, which is required when building without nedge
* add libmaxminddb which is required according to `docs/README.compilation`
* fetch `nDPI` version 2.6, which is found and build automatically
* update patch 0001: adapt to code reformatting
* remove patch 0002: the callback directory must no longer be writable
* remove patch 0003: SOCKET is no longer declared

###### Motivation for this change

ntopng 3.8 was released almost a year ago. It makes 2/3 patches unnecessary.
 
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72862
base-commit: e73c93d8e63af332f42b6ed820382dfdec6d2745
