From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hid_apple kernel module parameters not working
Date: Sun, 04 Dec 2016 23:12:38 +0000
Message-ID: <20906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20906
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have nixos 16.09 installed on my macbook pro retina, and I would like to fix a few keyboard mapping issues by setting the `fnmode` and `iso_layout` parameters for the `hid_apple` kernel module (as described [here](https://wiki.archlinux.org/index.php/Apple_Keyboard)).

When I set the parameters in my configuration.nix and rebuild and reboot, the mappings have not changed, and the value of the parameters does not appear to have changed either. 

The values are written to `/etc/modprobe.d/nixos.conf` but are not propagated to `/sys/module/hid_apple/parameters`.

Full output of all the tools that I could think to run in [this gist](https://gist.github.com/xwvvvvwx/e2761e2d9408d19dd80ee26973fcbd04)

### Steps to reproduce

1. Add the following lines to `/etc/nixos/configuration.nix`:

```
  boot.extraModprobeConfig = ''
    options hid_apple fnmode=2
    options hid_apple iso_layout=0
  '';
```

2. `sudo nixos-rebuild switch && reboot`

### Expected

2. module parameters at `/sys/module/hid_apple/parameters/` have been updated to the values set in `configuration.nix`

### Actual

2. module parameters are not the same as those set in `configuration.nix`. `fnmode` and `iso_layout` are set to 1.

## Technical details

* System: NixOS: `16.09`
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1198.6a9f087

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20906
