From: "fritz-k" <fritz-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-zmq binary is not installed
Date: Wed, 17 Apr 2019 13:40:12 +0000
Message-ID: <59774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59774
X-GitHub-Login: fritz-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
[emacs-zmq](https://github.com/dzop/emacs-zmq) is missing a binary. 


### Steps to reproduce
Install
```
(emacsPackagesNgGen emacs).emacsWithPackages (epkgs: [
    epkgs.melpaPackages.jupyter
    ]))
```
running `M-x jupyter-run-repl` warns about a missing binary of emacs-zmq which it then tries to build and fails at.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172138.5c52b25283a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.172138.5c52b25283a"`
 - channels(vu1073): `"home-manager-19.03, nixos-unstable-19.09pre175916.1fc591f9a5b, nixos-18.09-18.09.1985.749a3a0d00b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59774
