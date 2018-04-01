From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dfhack doesn't put its binaries on the `$PATH`
Date: Sun, 01 Apr 2018 20:03:18 +0000
Message-ID: <38307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38307
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `dfhack` package contains two binaries: `dfhack` and `dfhack-run`. These are both contained in the derivation, but are not put on the `$PATH`.

### Steps to reproduce
Install `nixos.dwarf-fortress-packages.dfhack` from nixpkgs unstable. Try to run `dfhack`. Observe it can't find the executable.

List the files in the [derivation](https://gist.github.com/mkaito/8f103b13f0ce4cbf0b369327621d88c0). Observe the binaries are present at the root, instead of a `bin` folder.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(chris): `""`
 - channels(root): `"nixos-18.09pre133621.56fb68dcef4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38307
