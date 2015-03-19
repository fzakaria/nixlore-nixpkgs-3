From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Difficulties installing kdeApps_latest or kdeApps_stable
Date: Thu, 19 Mar 2015 16:11:41 +0000
Message-ID: <6899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6899
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm following an [howto](https://nixos.org/wiki/KDE#How_to_install_KDE_5) for installing KDE5.
I'm able to install 4 or 5, but I seem to be unable to install the applications.

```
  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.kdm.enable = true;
  services.xserver.desktopManager.kde5.enable = true;

  environment.systemPackages = [
    pkgs.firefox
    pkgs.chromium
    pkgs.mendeley
    pkgs.spotify
    pkgs.vlc
    pkgs.openttd
    pkgs.kdeApps_stable
  ];

```

This fails with

```
building Nix...
building the system configuration...
error: cannot coerce a set to a string, at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix":103:79
(use ‘--show-trace’ to show detailed location information)
```

The howto states that one should append

```
filter isDerivation (builtins.attrValues kdeApps_stable);
```

to environment.systemPackages

I'm unfamiliar with the Nix language but I would expect the filter to return a list or iterable, however

```
  environment.systemPackages = [
    pkgs.firefox
    pkgs.chromium
    pkgs.mendeley
    pkgs.spotify
    pkgs.vlc
    pkgs.openttd
  ];

  environment.systemPackages ++ filter isDerivation (builtins.attrValues kdeApps_stable);
```

fails with

```
building Nix...
error: syntax error, unexpected CONCAT, expecting '.' or '=', at "/etc/nixos/configuration.nix":85:30
(use ‘--show-trace’ to show detailed location information)
error: syntax error, unexpected CONCAT, expecting '.' or '=', at "/etc/nixos/configuration.nix":85:30
(use ‘--show-trace’ to show detailed location information)
building the system configuration...
error: syntax error, unexpected CONCAT, expecting '.' or '=', at "/etc/nixos/configuration.nix":85:30
(use ‘--show-trace’ to show detailed location information)
```

What am I doing wrong here? :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6899
