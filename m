From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxd service disables AppArmor support because it cannot find apparmor_parser
Date: Thu, 28 Feb 2019 17:31:42 +0000
Message-ID: <56535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56535
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc @mt-caret 

## Issue description

When enabling lxd, I can see the following line in the logs:

```
 lxd[10032]: lvl=warn msg="AppArmor support has been disabled because 'apparmor_parser' couldn't be found"
```

which suggest that lxd will not be using apparmor.

However, the apparmor service starts successfully (although the second line below seems a bit odd):

```
systemd[1]: Starting apparmor.service...
apparmor_parser[9618]: Replacement succeeded for "/usr/bin/lxc-start".
apparmor_parser[9620]: Replacement succeeded for "lxc-container-default".
apparmor_parser[9620]: Replacement succeeded for "lxc-container-default-cgns".
apparmor_parser[9620]: Replacement succeeded for "lxc-container-default-with-mounting".
apparmor_parser[9620]: Replacement succeeded for "lxc-container-default-with-nesting".
apparmor_parser[9622]: Replacement succeeded for "/run/wrappers/bin/ping".
systemd[1]: Started apparmor.service.
```


### Steps to reproduce

Add

```
virtualisation.lxd.enable = true;
```

to `/etc/nixos/configuration.nix`

Then run

```shell
nixos-rebuild test
```

Then check the logs with

```shell
journalctl -u lxd -u apparmor
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 18.09.2265.8e70d4bd7d5 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2265.8e70d4bd7d5"`
 - channels(user): `"nixos-18.09.2265.8e70d4bd7d5, unstable-19.03pre170546.0f43790d2ce"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56535
