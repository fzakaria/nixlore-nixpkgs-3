From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/prometheus-exporters: replace nobody/nogroup
Date: Fri, 02 Aug 2019 17:23:25 +0000
Message-ID: <65810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65810
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Long overdue removal of nobody/nogroup from the exporters module.

###### Things done

When possible, exporters should use systemds `DynamicUser`, this is now the default for all exporters.
Because some exporters need filesystem access and such, they might still need a "real" user. For these scenarios it is possible to set `DynamicUser = false` and a user with a corresponding group will be created for that exporter to use, both following the pattern `<exporter-name>-exporter` (e.g. `varnish-exporter`).
This way neither nobody/nogroup nor root is used and multiple exporters don't need to be run under one shared user, keeping their access to metric sources separated.

Also replaced `script` by `ExecStart` for the wireguard exporter.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS (x86_64-linux & aarch64-linux)
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

----
/cc #55370

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65810
base-commit: c221f9fdf2775010384c995ff26bf2da683aaa43
