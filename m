From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add plotinus and module
Date: Tue, 13 Feb 2018 09:35:07 +0000
Message-ID: <34919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34919
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Plotinus](https://github.com/p-e-w/plotinus) add a menu search feature to all Gtk+3 applications.  Packaging the app is quite simple.  However, users of plotinus usually want to enable it for all applications; and add it to the environment in some way.

This PR is marked as WIP because I'm not sure if this is the best/correct way to add something to the environment.

Currently, the approach is to add the required variables (eg. `GTK3_MODULES`) to the environment when starting session via the display manager.  This was chosen as it would not affect other packages (eg. conditionally compiling it into GTK3 would cause mass rebuilds).

Looking for an opinion on if this is the correct way to do it.

###### Testing

`vm.nix`:
```nix
{ pkgs, config, ... }:
{
  services.xserver = {
    autorun = true;
    enable = true;

    windowManager.openbox.enable = true;
    displayManager.auto = {
      enable = true;
      user = "test";
    };
  };

  programs.plotinus.enable = true;

  users.extraUsers.test = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" ];
    password = "";
  };

  environment.systemPackages = with pkgs; [
    xterm
    gnome3.gnome-calculator
  ];
}
```
Then run:
```sh
nixos-rebuild build-vm -I nixpkgs=$HOME/nixpkgs -I nixos-config=vm.nix
./result/bin/run-nixos-vm
```
Inside the VM, open gnome-calculator.  Press `Ctrl-Shift-P` to open the menu searcher.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) -- N/A
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34919
base-commit: 177cfe33702b35e028e883e2c2c438acfe3f2844
