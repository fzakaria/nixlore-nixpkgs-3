From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] dhall-json: fix build
Date: Tue, 27 Aug 2019 23:29:01 +0000
Message-ID: <67438.c525522019@nixpkgs.nixlore.dev>
In-Reply-To: <67438@nixpkgs.nixlore.dev>
References: <67438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67438#issuecomment-525522019
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pinging @peti for this, but as far as my understanding goes:

I think `haskell-updates` should only be used for updates that influence Haskell package builds, like the `configuration-*` files or `generic-builder.nix`. On that branch hackage2nix will get run with `configuration-hackage2nix.yaml` to regenerate `hackage-packages.nix`, which then gets used [by hydra](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates#tabs-evaluations) to build everything (with potential fixes in `configuration-*.nix` files), whose results then get used to mark packages as broken, which in turn then `configuration-hackage2nix.yaml` again.

And doing this on a separate branch allows Haskell updates to be bunched together so they can be fixed up if necessary and be built by hydra before merging to master

While I guess updates to these files in `master` would also make it to that branch eventually, this might be annoying with merge conflicts, it might take a while for it to apply (if you change `configuration-hackage2nix.nix`), and the changes might make some packages not be cached for some time (since hydra doesn't build haskell changes in master I don't think).
