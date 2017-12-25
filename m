From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: easytag needs dconf as dependency
Date: Mon, 25 Dec 2017 08:12:47 +0000
Message-ID: <33043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33043
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I had installed `easytag` without dconf and I couldn't do anything, even the UI glitches
(for example I couldn't `Show Scanner -> Fill Tag`)

### Steps to reproduce
Install `easytag` without `dconf` package on the same system. ( I'm not fit with sandboxes so I cant "simulate" the problem yet )

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.70, NixOS, 17.09.2430.ed3b1bc8448 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2430.ed3b1bc8448"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`


### Fixing it ?

After I installed `dconf` using the `configuration.nix` like it was described in #2448 or #30866, it works
like it should. So I guess `dconf` should be a dependency of this package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33043
