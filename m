From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] lib: modules: clear documentation of priority overrides hierarchy
Date: Thu, 26 Sep 2019 22:16:14 +0000
Message-ID: <69397.c535706689@nixpkgs.nixlore.dev>
In-Reply-To: <69397@nixpkgs.nixlore.dev>
References: <69397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69397#issuecomment-535706689
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked into this myself, and one part is indeed a bit messed up.

## Derivation priorities

Nix derivation priorities are apparently used for two different decisions, with different default priorities!

### For deciding which files to use

One decision is made by environment builders to figure out which package a file should come from if multiple of them have one at some included path. The main environment builders are `pkgs.buildEnv` (declarative) and `nix-env` (statefully). Both of them use a default priority of **5** for this, and lower numbers mean higher priority. Source [for `buildEnv`](https://github.com/NixOS/nixpkgs/blob/8de985da0fd49219b1641c8e8fb13110452cbc47/pkgs/build-support/buildenv/default.nix#L70) and [for `nix-env`](https://github.com/NixOS/nix/blob/5038e1bec43a71c97ae7f8be07218a8a2edbb6a1/corepkgs/buildenv.nix#L14).

### For deciding which derivation to install

The second decision is made by `nix-env` as well, to decide which package to install when running `-i` (without `-A`) and there's multiple with the same name and version. For this, it uses a default priority of **0**! [Source](https://github.com/NixOS/nix/blob/5038e1bec43a71c97ae7f8be07218a8a2edbb6a1/src/nix-env/nix-env.cc#L204).

### Example of weirdness

So as a result, this can lead to some odd behavior. E.g. let `prio.nix` be
```nix
with import <nixpkgs> {};
let mkDrv = name: priority: runCommandNoCC name
  (lib.optionalAttrs (priority != null) { meta.priority = priority; })
  "mkdir $out; echo 'name = ${name}\npriority = ${toString priority}' > $out/priority";
in rec {
  aaa = mkDrv "foo" 4;
  bbb = mkDrv "foo" null; # Default priority, 0 or 5
  ccc = mkDrv "bar" 2;
}
```
We can have the following sequence of commands:
```shell
$ nix-env -f prio.nix -i foo
installing 'foo'
$ cat ~/.nix-profile/priority
name = foo
priority =
```
Here `nix-env` considered both `aaa` and `bbb` for installation because they have the requested name `"foo"`, but `bbb` with default priority was selected, because it's 0 in this case, which is of higher priority than `aaa`'s 4.
```
$ nix-env -f prio.nix -i bar
installing 'bar'
$ cat ~/.nix-profile/priority
name = bar
priority = 2
```
Here `nix-env` is installing `ccc` alongside the already installed `bbb`, but the file from `ccc` is preferred, because the default priority of `bbb` which is 5 in this case, is of lower priority than `ccc`'s 2.

## NixOS option priorities

### Override priorities

NixOS option override priorities are used by the NixOS module system to [decide which definitions of options should be used](https://github.com/NixOS/nixpkgs/blob/6a9f6958607351865a315fc8ea618247792d8705/lib/modules.nix#L450-L458). Only definitions with the highest priority get merged together to build the final value, all others are ignored/overridden. Option definitions by default have priority 100, a lower number means higher priority. Due to the implementation, 9999 is the lowest possible priority as of now.

[Functions `mkOverride`, `mkDefault`, `mkForce`, etc.](https://github.com/NixOS/nixpkgs/blob/6a9f6958607351865a315fc8ea618247792d8705/lib/modules.nix#L513-L521) can be used to change the priority of assignments. A bit confusing is how `mkDefault` isn't using the default priority, but 1000 instead, which is because `mkDefault` assigns a default *value* of the option, whereas 100 is the default *priority* of assigments. This means a normal option assigment will override any default values assigned elsewhere.

### Ordering priorities

Once the list of definitions to be used has been decided with override priorities, ordering priorities can be used to [control the ordering of definitions](https://github.com/NixOS/nixpkgs/blob/6a9f6958607351865a315fc8ea618247792d8705/lib/modules.nix#L463-L471). The default ordering priority is 1000, with [functions `mkOrder`, `mkBefore` and `mkAfter`](https://github.com/NixOS/nixpkgs/blob/6a9f6958607351865a315fc8ea618247792d8705/lib/modules.nix#L527-L533) to change it.
