From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.reflex does not build due to bounds on "these"
Date: Thu, 14 Feb 2019 10:42:12 +0000
Message-ID: <55758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55758
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixpkgs currently contains `these-0.7.7` from hackage, which is not out of bounds for `reflex-0.5`.
We would probably need a (tiny) patch for `reflex`, as a jailbreak is not sufficient.
Upstream bug: https://github.com/reflex-frp/reflex/issues/270

### Steps to reproduce

`nix-shell -p haskellPackages.ghcWithPackages(p: [p.reflex])`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-15-generic, Ubuntu, 18.10 (Cosmic Cuttlefish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(endgame): `"nixpkgs-19.03pre169106.1a88aa9e0cd"`
 - nixpkgs: `/home/endgame/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55758
