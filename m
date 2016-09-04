From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchipfs: draft
Date: Sun, 04 Sep 2016 18:45:07 +0000
Message-ID: <18296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18296
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A first draft to start discussion for a `fetchipfs` fixed output derivation.
###### Things done
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is a wip:
fetchipfs will take an ipfs path and an optional url. It tries first to download from ipfs via the localhost api and if that fails it'll try to download from the url and add the path to ipfs.

I've changed the `hello` program to showcase usage. After reaching consensus in discussion and filling holes, I'll force push to clean up the branch and remove the changes to `hello`.

The reasoning to not depend on `ipfs` is that it isn't that small and needs to be run as daemon, which would be only for nixos possible in an efficient manner.

Limitations: 
- It expects to find the ipfs api under localhost:5001, this should be probably customizable with environment variables.
- The ipfs path can and will be only verified when the ipfs daemon is running and reachable (if it's not in ipfs, but the daemon is reachable, it will download from the url, verify the sha and verify the resulting ipfs path by adding it to ipfs).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18296
base-commit: 393e646e4fab06b58542ace3ca2a90eab22c809d
