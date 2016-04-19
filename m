From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Tue, 19 Apr 2016 19:55:11 +0000
Message-ID: <10851.c212099317@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-212099317
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra

> Could you provide a little walkthrough on how to use this?

Sure, I will first detail a few arguments that I added to `top-level/default.nix`.  This file has 3 new arguments:
- `defaultPackages`: This argument describes the top-level files used to build the default set of packages.  This is an internal detail which is only used for making test cases.
- `quickfixPackages`: This argument describes top top-level files of another Nixpkgs tree which contains a custom version of the current tree of Nixpkgs, where packages are patched with ABI compatible changes.  This option expects the same layout as `defaultPackages`.  If this option is `null`, then no quick-fix / patches are created.
- `doPatchWithDependencies`: This argument describes that if `quickfixPackages` is not null, then the packages should be patched (sed) to have their dependencies updates.  Otherwise this will only recompile packages from the quickfix set, but not any of their dependencies.

In Hydra, we would have 2 channels, the `base` channel that may take time to catch-up with due to re-compilations, as we have today, and a new `secure` channel which will correspond to a new job.

The `base` channel will have no `quickfixPackages` input (= `null`).

The `secure` branch should be based on the commit of the latest `base` channel, thus lagging behind. The `secure` job should use the the `base` channel as input for the `defaultPackages` argument of the `top-level/default.nix` file, and use a Nixpkgs input taken from the `secure` branch of Nixpkgs repository for the `quickfixPackages` argument of the `top-level/default.nix` file.  The job input should also set `doPatchWithDependencies` to false, to avoid patching dependencies.

The content of the `secure` channel should look like:
```
secure channel
 |- default.nix (set the a default `quickfixPackages` argument)
 |- pkgs/ (from the `base` channel)
 |- lib/
 |- …
 |- quickfix/
    |- pkgs/ (from the `secure` Nixpkgs branch input)
    …
```
To locally test quickfixes, with patched dependencies, you can do the following:
```
$ git-new-workdir ./nixpkgs ./nixpkgs/quickfix
$ cd nixpkgs
$ <edit pkgs/top-level/default.nix to give the quickfixPackages argument>
$ cd ./quickfix
$ <edit any package such as the glibc>
$ cd - # back in nixpkgs
$ nix-build -A foobar -o foobar --dry-run
```
The modified `top-level/default.nix` should look something like:
```
, quickfixPackages ? {
    adapters = import ../../quickfix/pkgs/top-level/../stdenv/adapters.nix;
    builders = import ../../quickfix/pkgs/top-level/../build-support/trivial-builders.nix;
    stdenv = import ../../quickfix/pkgs/top-level/stdenv.nix;
    all = import ../../quickfix/pkgs/top-level/all-packages.nix;
    aliases = import ../../quickfix/pkgs/top-level/aliases.nix;
  }
```
If you want to see what hydra would build, you will have to toggle the default value of the `doPatchWithDependencies` argument inside `top-level/default.nix`.
