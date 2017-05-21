From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iwd: init at unstable-2017-04-21
Date: Sun, 21 May 2017 09:58:40 +0000
Message-ID: <25958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25958
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

iwd is a new wireless daemon mainly developed by Intel.
The module added is pretty basic and not very practical at the moment due missing external agents (for wifi password callbacks). However it might serve well as a technical preview.

Usage:

```
# /etc/nixos/configuration.nix
network.wireless.enable = false; # if it was enabled before
network.wireless.iwd.enable = true;
```

```
$ iwctl
[iwd]# help
....
[iwd]# device list
                                    Devices
--------------------------------------------------------------------------------
  Name                Address             State          Adapter   
--------------------------------------------------------------------------------
  wlp3s0              34:02:86:1a:7b:47   disconnected   phy0
```


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25958
base-commit: bce69a0b1a7140b573b9673f589476ce5ba140d9
