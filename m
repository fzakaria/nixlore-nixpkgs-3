From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox cannot find opengl when installed with nix-env
Date: Thu, 20 Sep 2018 07:58:34 +0000
Message-ID: <46939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46939
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If firefox is installed by `nix-env -i firefox` on a 18.09 system, it will not start but prints

```
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
Segmentation fault
```

### Steps to reproduce

-  On a system where firefox is not installed system-wide, install firefox with `nix-env -i firefox`.
-  run firefox
-  observe crash

Workaround:

- install firefox system-wide in `/etc/nixos/configuration/nix` with `environment.systemPackages = with pkgs; [ firefox ];`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 18.09beta302.9fa6a261fb2 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09beta302.9fa6a261fb2"`
 - channels(oever): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46939
