From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Unwrap Qt 5 packages
Date: Sat, 03 Jun 2017 15:19:23 +0000
Message-ID: <26336.c305981394@nixpkgs.nixlore.dev>
In-Reply-To: <26336@nixpkgs.nixlore.dev>
References: <26336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26336#issuecomment-305981394
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you refer to examples?

#### Maintainability

Whenever an old package gets a new dependency, I have to go through the whole dependency graph and prune the `$dev` outputs (the wrappers tend to be a little zealous about retaining outputs).

#### Interoperability

In another branch, I am packaging the KDE PIM suite (KMail, KOrganizer, Kontact, etc.). All the KDE packages are designed to detect optional runtime dependencies, but the PIM suite takes this to an extreme. With the wrappers, we either need to package the PIM suite as one monolith or tolerate large duplicate symlink farms for each package.

I don't like the monolith approach because it requires that we fight upstream's design for their software. It is designed to be installed into an environment and cooperate with other packages in that environment, and I don't like subverting that goal. Also, I imagine many users do not need or want the entire PIM suite; for example, they may only use KMail and do not want to install gigabytes of unrelated software.

We had a solution in `kdeWrapper` for dealing with large symlink farms. This works fairly well, but only if you don't use `nix-env`. I have some personal feelings about `nix-env` (I don't like it) but it is part of the Nix ecosystem and we need it to work right. Ultimately, `kdeWrapper` creates an environment to exist alongside the environments created by `nix-env` or `nixos-rebuild`. It duplicates the functionality of those environments, adding another layer of complexity, and it breaks `nix-env`... I think these are good reasons to seek another solution.


> Can nix-shell (or a future nix run) deal with propagatedUserEnvPkgs?

`nix-shell` cannot do so by itself, but I could modify the Qt tooling slightly to automatically generate an environment for each package that could be used with `nix-shell`. I think we can borrow a trick from `cabal2nix` to detect if we're running in `nix-shell` and switch to the environment automatically, instead of the package's default output.
