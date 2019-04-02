From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [WIP] Recursive debian packages
Date: Tue, 02 Apr 2019 11:33:06 +0000
Message-ID: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

We (as in "my employer and I") need to package software for debianoids (and RPM, but we're only looking into debian here).
I am therefore exploring the possibilities nix/nixpkgs gives us for building different versions for different customers with different patches and so on and so forth. Everything that is easy with nixpkgs (like custom compileflags, etc etc).

But, we need to ship .deb/.rpm packages. That is obviously not that easy with nixpkgs. There is support for building debian packages, which is `releaseTools.debBuild` - which only "kinda" works, as it leaves `/nix` artifacts in the resulting .deb - but that is a different topic.

So what am I doing here is: I try to build a whole dependency tree (all transitive dependencies) of a package as debian packages.

### Prerequisites

I want to work with _only_ nixpkgs and nix, no other tooling required

### Expected outcome

I can build a nixpkgs package and I get all required dependencies as `.deb`.
That means that I build `multitail` and get `ncurses.deb` and `multitail.deb` or I build `octaveFull` and I get `<long list of .deb files here>`.

### Current status

My functions can generate the attribute sets for the builder function (`releaseTools.debBuild`) pretty well... it works ~95% of the time.

Unfortunately, I can not do the full job:
```
$ nix repl # in nixpkgs clone
:l ./default.nix
pkgs.buildRecDebpkg.debPackageFor pkgs.multitail "multitail-deb"
error: cannot coerce a set to a string, at /home/user/nixpkgs/pkgs/build-support/release/debian-build.nix:34:5
```
And I *just do not get where this error comes from*.

### My request

So if some can have a look at my patches, I would welcome

1. Feedback on the general approach
1. Pointers on how to improve the approach or whether it is completely insane/bogus or whether there's a better way to do this
1. Pointers on where my error comes from and what to do about it

## Note

This is *WIP* and should not be considered for inclusion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58777
base-commit: 076d8ec67acac0dd2f77d15f2a0287fe481c4fe8
