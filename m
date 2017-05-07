From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.xserver.xautolock: add module
Date: Sun, 07 May 2017 12:01:14 +0000
Message-ID: <25578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25578
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I currently use `xautolock` for autolocking things.
However I'd like to have a declarative module rather than a hacked configuration in the `sessionCommands` option of the `displayManager`.

I tested it using the following configurations:

``` nix
{ #...
  services.xserver = {
    # configuration with disabled notifier (no notification published before autolock)
    enable = true;
    displayManager.slim.enable = false;
    displayManager.sddm.enable = true;
    desktopManager.default = "xfce";
    desktopManager.xterm.enable = false;
    desktopManager.xfce.enable = true;
    xautolock = {
      enable = true;
      time = 1;
      enableNotifier = false;
    };
  };
}
```

``` nix
{
  # ...
  services.xserver = {
    # configuration with enabled notifier (notification published before autolock)
    enable = true;
    displayManager.slim.enable = false;
    displayManager.sddm.enable = true;
    desktopManager.default = "xfce";
    desktopManager.xterm.enable = false;
    desktopManager.xfce.enable = true;
    xautolock = {
      enable = true;
      time = 1;
      locker = "i3lock";
      enableNotifier = true;
      notifier = "notify-send 'foo'";
    };
  };
}
```

I tested it using the following command:

```
NIXOS_CONFIG=`pwd`/vmtest.nix nixos-rebuild -I nixpkgs=$HOME/Projects/nixpkgs/ build-vm
```

#### Note:

I checked the `xsession` file and it seemed to work for me, however it would be nice if someone could **test** it **before** merging :-)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/25578
base-commit: 8584a169220a91791158c49e0021ca330092c712
