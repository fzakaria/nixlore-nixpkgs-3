From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New `nixos` executable
Date: Thu, 17 Jan 2019 15:49:01 +0000
Message-ID: <54188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54188
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nixos-rebuild` interface looks a bit archaic. Maybe we can have a better Nixos frontend CLI?

Just brain dump, but...

## Technical details

### Basic features:
- installable as package, even on non-nixos
- is named `nixos`
- is written in C++ and binds to Nix C++ library (or maybe Haskell? Nodejs? What you think?)
- autocomplete, ncurses, Nix 2.0
- commit to Git by default on each rebuild, warns on used .nix files outside of git repo

### Subcommands

First I'll describe existing `nixos-rebuild` switches, that should go into new command:

- `nixos-rebuild switch` -> `nixos rebuild`, `nixos rebuild --boot --activate`
- `nixos-rebuild boot` -> `nixos rebuild --no-activate`
- `nixos-rebuild test` -> `nixos rebuild --no-boot`
- `nixos-rebuild build` -> `nixos build`
- `nixos-rebuild dry-x` -> `nixos x --dry`, `nixos x --test`
- `nixos-rebuild --build-host` -> `nixos --build-on`
- `nixos-rebuild --target-host` -> `nixos --deploy-to`
- `nixos-rebuild switch --rollback` -> `nixos rollback` opens a curses screen so you can select what to rollback to

Then, existing commands should be intergrated. All of those should work on non-NixOS:

- `nixos-option X` -> `nixos option X`
- `nixos-generate-config` -> `nixos config --default`, outputs to stdout
- `nixos-install` -> `nixos install`
- `nixos-container XXX` -> `nixos container XXX`
- `nixos-version` -> `nixos -v`, `nixos --version`. `nixos -vv` should be same as `nix-info`

Some external projects should be merged in:

- `nixos-infect` -> `nixos infect --confirm-infect`, also `nixos infect --confirm-infect --deploy-to`

And probably some new stuff added:
- show all options -> `nixos options`, the output should be fast and compatible with FZF
- lustrate thing -> `nixos lustrate --confirm-lustrate`
- `nixos options --edit` should start a webserver, browser and provide interactive point-and-click editing experience

Anything missed?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54188
