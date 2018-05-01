From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] prometheus-varnish-exporter: 1.2 -> 1.4, update module
Date: Tue, 01 May 2018 14:22:09 +0000
Message-ID: <39814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39814
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- added `varnish/bin` to the exporter's PATH as varnishstat is expected to be in it
- enabled the tests
- added myself as maintainer
- extended the module to expose most of the exporters options
- intentionally did not expose the ["-N" flag](https://github.com/jonnenauha/prometheus_varnish_exporter/blob/dea6207d33c4ee2a3e11cb0f1b5f5e76750172f0/main.go#L80) as I did not find any reference to it in varnishstat and because it could still be used with `extraFlags`

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
/cc @MostAwesomeDude

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39814
base-commit: de60146f592feb6482a82fc27d9d01f713f34277
