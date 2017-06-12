From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.thefuck: init at 3.18
Date: Mon, 12 Jun 2017 12:13:49 +0000
Message-ID: <26529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26529
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This tool (https://github.com/nvbn/thefuck) is highly needed to increase my productivity on mondays like this.

I created a module which automatically builds the alias `thefuck --alias` needed for the actual setup and a python package to build `thefuck`.

I tested the change using the following configuration:

``` nix
{
  fuck = { pkgs, lib, ... }: with lib; {
    programs.thefuck.enable = true;

    users.extraUsers.test = {
      password = "123456";
      extraGroups = [ "wheel" ];
      isNormalUser = true;
      shell = "/run/current-system/sw/bin/zsh";
    };

    # used to confirm that it works with `zsh` as well
    programs.zsh.enable = true;
  };
}
```

Command to bootstrap the VM:

```
NIX_PATH=nixpkgs=$HOME/Projects/nixpkgs/ nixos-build-vms vmtest.nix
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26529
base-commit: 2444eab485ed6631fea02577b0d21c808405fd5e
