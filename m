From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Separate truely top-level code from per-bootstrapping-stage code
Date: Sat, 17 Dec 2016 00:59:57 +0000
Message-ID: <21209.c267731359@nixpkgs.nixlore.dev>
In-Reply-To: <21209@nixpkgs.nixlore.dev>
References: <21209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21209#issuecomment-267731359
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not stages, but collections / indexes of packages.
The stages would be the steps taken by the top-level to aggregate stdenv and others.

I think `pkgs/indexes/node-packages.nix` makes more sense than `pkgs/stages/node-packages.nix`.
Also, if all these indexes / collections are suffixed by `-packages`, maybe we should move this particle to the directory name, if it is not explicit yet, such as `pkgs/indexes/npm.nix`, `pkgs/indexes/pip.nix`, `pkgs/indexes/cabal.nix` ?

What do you think?
