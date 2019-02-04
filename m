From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Mon, 04 Feb 2019 13:52:16 +0000
Message-ID: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS, `TMPDIR` is not set by default, but it is set to `/run/user/$UID` in Nix shells.

If I set `services.emacs.enable = true`, an Emacs daemon is started automatically by `systemd`, using the system environment. This, as `TMPDIR` is not defined, the socket is created under `/tmp`.

If I use `emacsclient` outside of a Nix shell, all works properly. Now, if I use `emacsclient` *inside* a Nix shell, it looks for the socket under `/run/user/$UID` as `TMPDIR` is set: it does not work.

### Steps to reproduce

1. Start an Emacs daemon outside of a Nix shell
2. Start a Nix shell
3. Run `emacsclient -c`: it does not work

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03pre166987.bc41317e243 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"home-manager, jpc-nix, nixos-19.03pre166987.bc41317e243"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Possible workarounds

1. Setting an `emacsclient` alias prefixed by `TPMDIR=/tmp`. This would work as expected, but it would be platform-specific: on macOS for instance, the `TMPDIR` is correctly set both inside and outside Nix shells.

2. Setting `environment.variables.TPMDIR = "/run/user/$UID";`. I went for this one, but I a now facing another issue: when running `nixos-rebuild switch` after a reboot, I get a `/run/user/0` not found error, and I need to manually create this directory.

Is there any reason `TMPDIR` is not set outside Nix shells?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55201
