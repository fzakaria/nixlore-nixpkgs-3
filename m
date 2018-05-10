From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dit: render issues (ncurses)
Date: Thu, 10 May 2018 22:13:56 +0000
Message-ID: <40305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40305
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I noticed that the output get's corrupted when i used PAGE-UP und PAGE-DOWN to navigate through files. Then sometimes characters stay on the display where other should be...

https://asciinema.org/a/V0gEYXLSzOQuJ05PtFicGPCAk

visible at 0:32 and 3:56.

@matthiasbeyer is that similar to https://github.com/NixOS/nixpkgs/issues/29355?

here is my upstream bugreport: https://github.com/hishamhm/dit/issues/30

the maintainer asks:

>I've had htop users in the past who had similar weird problems when their libncurses version did not match the version of their ncurses headers. Do you happen to have multiple ncurses versions installed?

i think with nix, only the specified dependencies should be visible to the application, right?

for htop, we don't have any special fixes. https://github.com/NixOS/nixpkgs/blob/release-18.03/pkgs/tools/system/htop/default.nix

### Steps to reproduce

1. open text file in dit
2. scroll und and down

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.03.132275.2352d46904d, nixos-hardware, unstable-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40305
