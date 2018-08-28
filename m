From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New jupyter service
Date: Tue, 28 Aug 2018 08:55:41 +0000
Message-ID: <45697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45697
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Follow up of the newly merged jupyter service (thanks to the authors, that's super cool !):
https://github.com/NixOS/nixpkgs/commit/4d3ce5ca36a145748a4938cb0127c115d8fbacf0 from the PR https://github.com/NixOS/nixpkgs/pull/33673

First of all I've noticed a few errors in the doc (space/missing curly dollar) that generates errors.
For instance if I use the exmaple given for services.jupyter.kernels, I get:
`string 'lib/python3.6/site-packages/ipykernel/resources/logo-32x32.png' doesn't represent an absolute path, at /home/teto/dotfiles/nixpkgs/modules/jupyter.nix:35:20`

I am looking at getting ihaskell running through this new service which makes `./services/misc/ihaskell.nix` redundant  (should we remove it ?). It would be better to have the ihaskell package generate a kernel.json as sagemath does (well it's just copied from upstream "/share/jupyter/kernels/sagemath/kernel.json").

A bit of doc on kernel specs:
nixos/modules/services/development/jupyter/kernel-options.nix 
https://jupyter-client.readthedocs.io/en/stable/kernels.html#kernel-specs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45697
