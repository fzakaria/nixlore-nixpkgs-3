From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS on NixOS [Chrome stopped to print]
Date: Wed, 14 Feb 2018 14:26:45 +0000
Message-ID: <34963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34963
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Chrome stopped to print someday on nixos-unstable

1. Both Chrome and Firefox look for `/run/cups.sock` socket but our CUPS module only creates `/run/cups/cups.sock`
2. We only listen at `127.0.0.1` by default, but both Chrome and Firefox probe `::1` first. Firefox then fallbacks to `127.0.0.1` but Chrome by some reason doesn't and so it never prints.

### Steps to reproduce

Printing doesn't work in Chrome out of box.
After adding
`services.printing.listenAddresses = [ "::1:631" "127.0.0.1:631" ]`
to config it starts to work again.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.16, NixOS, 18.03.git.6acfa35 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre127867.6acfa356ddc"`
 - nixpkgs: `/home/gnidorah/tmp/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34963
