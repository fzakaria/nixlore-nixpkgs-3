From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual Ch. 6 Package management ambiguous examples
Date: Mon, 11 Feb 2019 09:37:09 +0000
Message-ID: <55556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55556
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixos declarative package management has zero explanation for why trying to install a package using `nixos.packagename` causes an error:

This example code in the manual:
```
$ nix-env -qaP '*' --description
nixos.firefox   firefox-23.0   Mozilla Firefox - the browser, reloaded
...
```
has this note under it, which is misleading:

> (The nixos prefix allows distinguishing between different channels that you might have.)

I took this advice and applied it directly to my declarations in a separate .nix file, since I am subscribed to the nixos stable channel:
```
{ config, pkgs, ... }:

{
  environment.systemPackages = [
    nixos.firefox
  ];
}
```
however, `nixos.firefox` causes an error (whereas `pkgs.firefox` does not):
```
# nixos-rebuild build
building Nix...
building the system configuration...
error: attribute 'nixos' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:163:28
```
1. What does `nixos.packagename` require in order to be valid syntax? When would I use this?

To add to the confusion, https://nixos.wiki/wiki/Cheatsheet contains examples (shown below) that are inconsistent with Ch. 6.

Cheatsheet:
```
systemPackages = with pkgs;
                    [ <other packages...> emacs ];
```
It is not apparent to the reader that the writer excluded the required `environment = {` line before the `systemPackages` line. To make this even more confusing, the `systemPackages` statement uses a `with pkgs` statement, which has zero explanation.

2. Make the required `environment =` block apparent and make the examples consistent for the sake of the reader.
3. What is the purpose of the `with` statement in this context?

Proposal: add answers for these questions to the manual.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55556
