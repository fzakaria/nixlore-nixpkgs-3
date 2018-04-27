From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: cupsd module overrides LogLevel
Date: Fri, 27 Apr 2018 16:22:36 +0000
Message-ID: <39611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39611
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The documentation for the `services.printing.extraConf` option suggests that it can b used to set the `LogLevel`. However, the initial value of `services.printing.extraConf` also includes `LogLevel`, overriding the value potentially given by the user.

### Steps to reproduce

Try setting `services.printing.extraConf = "LogLevel debug2"` and be surprised when `journalctl -u cupsd` produces no more output than it did previously. Examine `/etc/cups/cupsd.conf` and find that `LogLevel info` in the initial value of `services.printing.extraConf` appears after the overridden value.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.36, NixOS, 18.09.git.bea11a3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos, nixpkgs"`
 - channels(ben): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39611
