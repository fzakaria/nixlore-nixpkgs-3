From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: common-updater-scripts: incorrect handling of latest nix's hash mismatch messages
Date: Wed, 30 Jan 2019 20:56:29 +0000
Message-ID: <54962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54962
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When used with latest Nix the "new" hash is extracted incorrectly, `sha256 = "got:   sha256:hashgoeshere` or thereabouts.  This seems to be due to Nix changing the message used to be more friendly to humans:

https://github.com/NixOS/nix/pull/2574



### Steps to reproduce

Use an update script invoking common-updater-scripts.  Sorry, LMK if repro is needed.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

I don't expect this to be helpful but happy to provide anyway!

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.5, NixOS, 19.03.git.06b6bb8 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3dtz6739_232d967`
 - channels(will): `"nur-nopkgs, testing, unstable-19.03pre166987.bc41317e243, nixos-1609-16.09.1943.25f4906da6"`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54962
