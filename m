From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neomutt's bundled smime_keys tool doesn't find openssl
Date: Mon, 26 Feb 2018 07:22:56 +0000
Message-ID: <35654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35654
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Neomutt's bundled `smime_keys` tool is unable to find `/usr/bin/openssl`. We should probably replace that string in the perl script.

### Steps to reproduce

> nix-shell -p neomutt --run "smime_keys add_p12 <path some to valid .p12 cert>"

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.5, NixOS, 17.09.3047.8bce347f02f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12pre5873_b76e282d`
 - channels(root): `"nixos-17.09, nixos-unstable-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35654
