From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Introduce NixOPS plugin structure
Date: Tue, 29 Oct 2019 19:40:01 +0000
Message-ID: <72266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72266
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.nixopsCore now contains only the None/AWS/Hetzner backends,
other backends are available through pkgs.nixopsPlugins such as
pkgs.nixopsPlugins.nixops-vbox for VirtualBox.

There is also a convenience pkgs.nixopsWithPlugins which makes it
possible to quickly package a NixOPS with additional backends e.g:
```Nix
let
  nixopsGCE = nixopsPlugins.buildNixOpsPlugin rec {
    pluginName = "gce";
    src = builtins.fetchGit "https://github.com/AmineChikhaoui/nixops-gce";
    version = "pre853_aca0173";
    propagatedBuildInputs = [ python2Packages.libcloud ];
  };
in nixopsWithPlugins {
  plugins = with nixopsPlugins;
    [ nixops-aws nixops-hetzner nixops-libvirtd nixops-datadog nixops-vbox ]
    ++ [ nixopsGCE ];
}
```
###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @disassembler @edolstra @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72266
base-commit: 3c39093c0d1ca383475930e9d2d993e1d3958160
