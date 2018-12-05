From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] grafana: 5.3.4 -> 5.4.0
Date: Wed, 05 Dec 2018 18:36:41 +0000
Message-ID: <51583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51583
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Latest release](https://github.com/grafana/grafana/releases/tag/v5.4.0) which includes various bugfixes, some new features and also a "breaking change" regarding database connection limits.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Successfully ran tests for 86_64-linux and aarch64-linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I updated the default for `database.connMaxLifetime` in the module.

(Note that go still failes to compile grafana on hosts with too many available cores.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51583
base-commit: ab22183941afd99a29b6ea5cc1c12ec391cd453f
