From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slimThemes: use sane name and description
Date: Thu, 24 Oct 2019 16:47:43 +0000
Message-ID: <71924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71924
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, the package name of SLiM themes is just it's name. That leads to some problems:

- this name appears in installed packages (nix-env -q) and repolory
- it can get confused with other programs of the same name (e.g. https://repology.org/project/lunar/versions)
- it is not obvious that it is a theme
- naming is not consistent. other themes use the scheme `numix-gtk-theme`, `adapta-kde-theme`, `deepin-sound-theme`, see https://nixos.org/nixos/packages.html?channel=nixos-19.09&page=2&query=theme

So i propose to change the name to `${fullName}-slim-theme-${version}`, e.g. `nixos-slim-theme-testing`.

I also changed the install directory name to just the fullName:
```
$ tree /nix/store/pfd6wi7n6l3k4r75a4i3dmr32dfqd8yv-nixos-slim-theme-testing
/nix/store/pfd6wi7n6l3k4r75a4i3dmr32dfqd8yv-nixos-slim-theme-testing
└── share
    └── slim
        └── themes
            └── nixos
                ├── background.png
                ├── LICENSE
                ├── panel.png
                ├── preview.png
                ├── README.md
                └── slim.theme
```
The Attribute name was not changed, so it should not break anything.

I don't use SLiM, so i would like to have at least one user test this change.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @jagajaga, @AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71924
base-commit: f8d639b0188ddc9f58463f8f62beb67fb0137211
