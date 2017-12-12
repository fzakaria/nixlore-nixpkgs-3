From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yabar: add module
Date: Tue, 12 Dec 2017 00:16:04 +0000
Message-ID: <32582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32582
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To make the configuration of `yabar` more pleasant and easier to
validate, a NixOS module will be quite helpful.

An example config could look like this:
```
{
  programs.yabar = {
    enable = true;
    bars.top.indicators.exec = "YA_DATE";
  };
}
```
The module adds a user-owned systemd service which runs `yabar` after
starting up X.

<del> __NOTE:__ I'd be happy to contribute a testcase, but I don't know how to properly talk to a user unit using `$m->waitForUnit();` as this will be needed to check if `yabar` is really running by the currently authenticated user. </del>

The change can be tested with the newly introduced test or the following vm config:
``` nix
{
  yabartest = { pkgs, ... }: {
    users.extraUsers.vm = {
      password = "vm";
      isNormalUser = true;
      extraGroups = [ "wheel" ];
    };

    services.xserver = {
      enable = true;
      desktopManager = {
        default = "none";
        xterm.enable = false;
      };
      windowManager = {
        i3.enable = true;
        default = "i3";
      };
    };

    programs.yabar = {
      enable = true;
      package = pkgs.yabar-unstable;

      bars = {
        top = {
          indicators = {
            ya_workspace = {
              exec = "YABAR_WORKSPACE";
            };
            ya_date = {
              exec = "YABAR_DATE";
            };
          };
        };
        bottom = {
          position = "bottom";
          indicators = {
            ya_workspace = {
              exec = "YABAR_WORKSPACE";
              align = "right";
              extra = {
                fixed-size = 300;
                internal-prefix = "abcdef";
              };
            };
          };
        };
      };
    };
  };
}
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32582
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
