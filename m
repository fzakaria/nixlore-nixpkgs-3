From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Thu, 23 Jan 2020 02:32:14 +0000
Message-ID: <78346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In https://github.com/NixOS/nixpkgs/pull/49492 @mkaito mentions their usecase of running `nitrogen --restore` to set the background image, which could be implemented with e.g. `services.xserver.windowManager.i3.extraSessionCommands`, but only if the code for `~/.background-image` wouldn't run after that, which sets a black background, which was done because of https://github.com/NixOS/nixpkgs/pull/25101.

This PR gets rid of setting the background to black again, which I think was the wrong solution to that problem.

This can be tested with a `configuration.nix` like
```nix
{ config, pkgs, ... }: {
  services.xserver = {
    enable = true;
    displayManager.auto = {
      enable = true;
      user = "demo";
    };
    windowManager.i3 = {
      enable = true;
      extraSessionCommands = ''
        ${pkgs.feh}/bin/feh --bg-max ${config.boot.loader.grub.splashImage}
      '';
    };
  };

  users.users.demo = {
    initialPassword = "";
    isNormalUser = true;
  };
}
```

which when ran with
```bash
$ nix-build nixos --arg configuration ./configuration.nix -A vm
$ result/bin/run-nixos-vm
```

results in the background image being set:

![2020-01-23_03-28](https://user-images.githubusercontent.com/20525370/72951946-7d00a280-3d90-11ea-8572-d413d85d6370.png)

which wasn't possible like this previously

Ping @mkaito @worldofpeace @jtojnar @hedning 

Note: The first commit is just a cleanup

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78346
base-commit: 5c8c62902ff033b94aa3f6bc483d05ad7c104214
