From: "sasoiliev" <sasoiliev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electrum fails to start with "This application failed to start because it could not find or load the Qt platform plugin "xcb" in ""."
Date: Thu, 29 Mar 2018 16:40:12 +0000
Message-ID: <38053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38053
X-GitHub-Login: sasoiliev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The electrum application fails to start with the message:

```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
Aborted
```

### Steps to reproduce

1. Install electrum: nix-env -iA nixos.electrum
2. Try to start it: electrum

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.3204.d16ffa15090 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3204.d16ffa15090"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38053
