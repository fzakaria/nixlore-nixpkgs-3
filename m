From: "CosmicToast" <CosmicToast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keybase GUI shouldn't check hardcoded /keybase mountpoint
Date: Sat, 04 Nov 2017 21:42:52 +0000
Message-ID: <31261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31261
X-GitHub-Login: CosmicToast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The keybase-gui wrapper checks for a [hardcoded value](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/keybase-gui/default.nix#L71) to see if kbfs is mounted there.

However, this is configurable through the kbfs service, and defaults to [~/keybase](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/network-filesystems/kbfs.nix#L22).

The wrapper should either be hard-coded to whatever `options.services.kbfs.mountPoint` is, or verify the status some other way (e.g calling `keybase status`).


### Steps to reproduce
1. Set the following in configuration.nix
    ```
    services.keybase.enable = true;
    services.kbfs.enable = true;
    ```
2. `nix-env -iA nixos.keybase-gui`
3. rebuild your configuration
4. try to launch keybase-gui

#### Expected behavior
Tests pass and keybase-gui launches.

#### Actual behavior
```
Keybase is not mounted to /keybase.
You might need to run: kbfsfuse /keybase
Set NIX_SKIP_KEYBASE_CHECKS=1 if you want to skip this check.
```


## Technical details

* System: 18.03pre119292.cfafd6f5a8 (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre119292.cfafd6f5a8
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31261
