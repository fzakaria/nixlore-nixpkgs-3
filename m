From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.compton: add `opacityRules` option
Date: Thu, 12 Oct 2017 19:15:37 +0000
Message-ID: <30364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30364
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A true hacker requires a transparent terminal ;)

Furthermore I'd love to have this configurable using the `services.compton` module.

To test the change I built the following test VM:
``` nix
{
  compton = { pkgs, ... }: {
    users.extraUsers.vm = {
      isNormalUser = true;
      password = "vm";
    };
    environment.systemPackages = [ pkgs.google-chrome ];
    services.xserver = {
      enable = true;
      windowManager.i3.enable = true;
      windowManager.default = "i3";
    };
    services.compton = {
      enable = true;
      opacityRules = [ "70:class_g = 'Google-chrome'" ];
    };
    nixpkgs.config.allowUnfree = true;
  };
}
```
This makes `google-chrome` transparent in the VM.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30364
base-commit: a25ded05d86830d3e23823da9b527ae6a4355f2e
