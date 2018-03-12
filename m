From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: erlang: Build error caused by unrelated changes to `buildRubyGem`
Date: Mon, 12 Mar 2018 09:29:39 +0000
Message-ID: <36853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36853
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixpkgs.rebar` fails to build with a cryptic error message, seemingly caused by a totally unrelated change to `buildRubyGem` in fced35fa44098be0296d8b42166583bd5e505141:

```
% nix build nixpkgs.rebar
builder for '/nix/store/xpd08z3q4ws5rcsgm0jdz3a7xvhl4lah-rebar-2.5.1.drv' failed with exit code 1; last 10
log lines:
  source root is rebar-2.5.1
  setting SOURCE_DATE_EPOCH to timestamp 1406741869 of file rebar-2.5.1/test/upgrade_project/rel/reltool.config
  patching sources
  configuring
  no configure script, doing nothing
  building
  {"init terminating in do_boot",{'cannot get bootfile','start_clean.boot'}}
  init terminating in do_boot ()
```
`git-bisect` points to fced35fa44098be0296d8b42166583bd5e505141 as the cause which seems unrelated. However, reverting this commit fixes the build.

@aneeshusa investigated this some more in https://github.com/NixOS/nixpkgs/commit/fced35fa44098be0296d8b42166583bd5e505141#commitcomment-27975737 - here is a copy:

## @aneeshusa's investigation:

@the-kenny I did some digging but didn't find anything concrete.
I was able to reproduce your git bisect result. Looking at the rebar -> ruby dependency chain, this is what I see:
```
rebar3 -> erlang -> wxwidgets -> gtk+ -> cups -> systemd -> libidn2 -> ronn -> ronn-gems -> all the ruby bits
```
All of these build except the final rebar3, and [ronn](https://github.com/rtomayko/ronn) is a manual building tool, so I'm not really sure how the ruby change broke rebar3.
I also tried a couple of other erlang releases (R19, etc.) which seemed to get past the error the R20 release encountered very early on.

I also did `nix-shell --pure -A beam.packages.erlangR20.rebar` and didn't see anything ruby or ronn related. I do have sandboxing turned on.

I added a trace to this file to print out the gemName on each instantation; this is the output when instantiating R20 rebar:
```
trace: ronn
trace: hpricot
trace: mustache
trace: rdiscount
trace: bundler
trace: bundler
```
This is also the same trace for `-A ronn`, so these all seem strictly ronn-related.

My only wild remaining guesses are:
- Something in the Nix bootstrap depends on ruby somehow? (Didn't seem to be the case from my brief survey, though)
- Some heuristic got broken, think file(1)/libmagic??

Hopefully this helps a bit.

### Steps to reproduce

`nix build nixpkgs.rebar`
`git revert fced35fa44098be0296d8b42166583bd5e505141`
`nix build nixpkgs.rebar`

## Technical details

```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 18.09.git.8f9e814 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `""`
 - channels(moritz): `"nixos-16.03-16.03.1242.c5cbda2"`
 - nixpkgs: `/home/moritz/nixos-configurations/x260/nixpkgs` (a9e1ae3d2981514616596f52c510a3c9bc035cb3)
```

## Similar Issues

#36823 looks similar, but is caused by another (also seemingly unrelated) commit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36853
