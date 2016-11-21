From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elm2nix
Date: Mon, 21 Nov 2016 11:51:43 +0000
Message-ID: <20601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20601
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Elm](http://elm-lang.org/) is written in Haskell and has a very sane package manager. It shouldn't be too hard to be able to deploy all Elm packages with Nix.

I don't have enough free time to program this atm, but I'd like to drop my research here how I'd do it.

### Generating all packages

Elm serves a single JSON (per Elm release) that returns all packages registered upstream:

http://package.elm-lang.org/all-packages (Elm 0.18)

We'd have to create a storage (git repository) with the following metadata per package:

- generate sha256 of the tarball downloaded from github
- elm-package.json (for later processing)

As usual, we'd then build all packages and provide binaries (probably not on hydra.nixos.org).

### elm2nix

It would use Elm haskell API to determine the latest versions based on local elm-package.json and generate `default.nix` to be used to build your project.

Functions for generating versions and names:

https://github.com/elm-lang/elm-compiler/blob/master/src/Elm/Package.hs

Logic that determines if file should be downloaded (and thus where to unpack Nixified elm packages): https://github.com/elm-lang/elm-package/blob/master/src/Install/Fetch.hs#L137

Nix integration would just unpack packages to folders like `./elm-stuff/packages/debois/elm-dom/1.2.2/` and then run `elm install .` in order to avoid networking at build time.

### Questions

1) what if it uses the newest package that is not already indexed by Nix?

This one is tricky, as it's impossible to be able to be up to date without some delay unless a user was able to generate a new set or be able to override (manual work).

We'd have to research if elm install does lookup local folders first and just use those instead of the very latest upon installation.

### Relevant work

- https://github.com/elm-lang/elm-package/pull/245

My estimate is about a few days of work to get a prototype working :)

cc @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20601
