From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Home-assistant doesn't build on unstable
Date: Sun, 10 Feb 2019 16:23:08 +0000
Message-ID: <55527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55527
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Home assistant package, version 0.86.4 does not build in unstable channel.

It seems it tries to build a wheel file (command `bdist_wheel`), but fails because python-wheel is probably missing.

### Steps to reproduce
Use `services.home-assistant.package = unstable.home-assistant` in nixos config.

## Technical details
```
building '/nix/store/w9kg3n0yyfdrrksrd1iis5s317gs1xp4-homeassistant-0.86.4.drv'...
unpacking sources
unpacking source archive /nix/store/pxv5z4gm2wc4rwza3rnvpsw0lcn218bi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/virtualization/vagrant/provision.sh
patching sources
configuring
building
usage: nix_run_setup [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: nix_run_setup --help [cmd1 cmd2 ...]
   or: nix_run_setup --help-commands
   or: nix_run_setup cmd --help

error: invalid command 'bdist_wheel'
builder for '/nix/store/w9kg3n0yyfdrrksrd1iis5s317gs1xp4-homeassistant-0.86.4.drv' failed with exit code 1
cannot build derivation '/nix/store/zh1vshn4pr0pgkdvxn1vx297wghwxh28-unit-home-assistant.service.drv': 1 dependencies couldn't be built
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.95, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2127.5225d4bf019, unstable-19.03pre168613.ffc604e5579"`
 - nixpkgs: `/var/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55527
