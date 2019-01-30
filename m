From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-upgrade.service: error: executing 'git': No such file or directory
Date: Wed, 30 Jan 2019 15:22:11 +0000
Message-ID: <54946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54946
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In my `/etc/nixos/configuration.nix` I have:

```nix
{ pkgs, config, ... }:

let
  unstable = import (fetchGit {
    name = "nixos-unstable-2019-01-10";
    url = https://github.com/nixos/nixpkgs/;
    rev = "77ec7d75a9effb1d45dc3c01fb1261be43bcc1e0"; # py3status 3.15
  }) {
    config = config.nixpkgs.config;
  };
in
{
    systemPackages = with pkgs; [
      unstable.kitty
    ];
  };

  system.autoUpgrade = {
    enable = true;
    dates = "daily";
  };
}
```

However, looking at `nixos-upgrade.service` logs, I got:

```
● nixos-upgrade.service - NixOS Upgrade
   Loaded: loaded (/nix/store/h0zrzjf8wnjarfzjg347kvw1c9h0y229-unit-nixos-upgrade.service/nixos-upgrade.service; linked; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2019-01-30 13:13:18 -02; 2s ago
  Process: 29560 ExecStart=/nix/store/rr81z5vhylz63rixkbcarnjgrkkvkr36-unit-script-nixos-upgrade-start (code=exited, status=1/FAILURE)
 Main PID: 29560 (code=exited, status=1/FAILURE)

jan 30 13:13:16 mirai-nubank rr81z5vhylz63rixkbcarnjgrkkvkr36-unit-script-nixos-upgrade-start[29560]: unpacking channels...
jan 30 13:13:16 mirai-nubank rr81z5vhylz63rixkbcarnjgrkkvkr36-unit-script-nixos-upgrade-start[29560]: building Nix...
jan 30 13:13:17 mirai-nubank rr81z5vhylz63rixkbcarnjgrkkvkr36-unit-script-nixos-upgrade-start[29560]: building the system configuration...
jan 30 13:13:18 mirai-nubank rr81z5vhylz63rixkbcarnjgrkkvkr36-unit-script-nixos-upgrade-start[29560]: error: executing 'git': No such file or directory
jan 30 13:13:18 mirai-nubank rr81z5vhylz63rixkbcarnjgrkkvkr36-unit-script-nixos-upgrade-start[29560]: error: executing 'git': No such file or directory
jan 30 13:13:18 mirai-nubank rr81z5vhylz63rixkbcarnjgrkkvkr36-unit-script-nixos-upgrade-start[29560]: error: program 'git' failed with exit code 1
jan 30 13:13:18 mirai-nubank rr81z5vhylz63rixkbcarnjgrkkvkr36-unit-script-nixos-upgrade-start[29560]: (use '--show-trace' to show detailed location information)
jan 30 13:13:18 mirai-nubank systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=1/FAILURE
jan 30 13:13:18 mirai-nubank systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
jan 30 13:13:18 mirai-nubank systemd[1]: Failed to start NixOS Upgrade.
```

Running `nixos-rebuild switch --upgrade` as a user works. I think because `nixos-rebuild` inside service runs without `PATH` it does not find  `git` installed in the system.

### Steps to reproduce

Added a package backport using `fetchGit` in your `/etc/nixos/configuration.nix`, set `system.autoUpgrade = true` and run `systemctl start nixos-upgrade.service`.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.95, NixOS, 18.09.1985.749a3a0d00b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1985.749a3a0d00b, nixos-unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54946
