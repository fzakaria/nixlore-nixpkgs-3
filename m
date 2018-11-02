From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: "Save as Admin" broken
Date: Fri, 02 Nov 2018 12:25:38 +0000
Message-ID: <49643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49643
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upstream issue of the presumed cause: https://github.com/jorangreef/sudo-prompt/issues/77

### Fixes that _don't_ work

I tried doing:
```sh
sed "s@/usr/bin/pkexec@/run/wrappers/bin/pkexec@" -i $out/lib/vscode/resources/app/node_modules.asar
```
in the derivation, that doesn't work

### Steps to reproduce

- Open a file your user can't write (for example /etc/nixos/configuration.nix)
- Try to save it
-
  http://imgur.com/fQ4lHiJl.png <http://i.imgur.com/fQ4lHiJ.png>
- Click "Retry as admin..."
- Nothing happens

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0, NixOS, 19.03pre157809.cc41aefe448 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre157809.cc41aefe448"`
 - channels(synthetica): `"nixos-18.03pre119110.2ddcdcce26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49643
