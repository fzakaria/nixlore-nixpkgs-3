From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do you work around broken haskell packages?
Date: Wed, 25 Mar 2020 22:38:36 +0000
Message-ID: <83383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83383
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if this doesn't belong here, I can post it somewhere else if needed.

# My problem

In #83380 I ran into an issue trying to use `beam-core` with nixos. I know from experience that it's probably not building because nixpkgs has a newer hashable and/or vector-sized than the constraints of beam-core allow which looked to be resolved in [the next beam release](https://github.com/tathougies/beam/blob/ff6d16daa189355db4cf24e90d8173768c1418bb/beam-core/beam-core.cabal#L69).

So the fix here that would have let me continue using nix instead of using stack would be to use the version of beam-core from github.

I understand plain nix can be used for this, but it's hard to recall. It's hard to recall because I have to keep reverting back to stack. This issue is a large part of the reason I can't just use nix by default.

# My Attempt

## Where I'm at

I started by just trying to use `nix-shell -p '(haskellPackages.ghcWithPackages (p: [p.beam-core p.beam-sqlite p.text]))'` mostly because I couldn't remember how to make a shell.nix. Stack for instance lets you just use either `stack init` or `stack new` for this case.

Saying that though, I remember I can generate a default.nix and shell.nix with cabal2nix.

## Generating default.nix and shell.nix
```
$ cabal2nix . > default.nix  # remembering this is easy enough
$ cabal2nix --shell . > default.nix # I only remember I can use --shell here because of the amount of times i've tried to do this, I think many others would have given up
```
Maybe generating both default.nix and shell.nix when calling `cabal2nix init` would be a good idea?

The observant might notice I overwrote `default.nix` with the shell version. I make this mistake often, so one command to generate these common files to get started would be nice.

## Quick pause

Now I've got the equivalent of my original `nix-shell -p '(haskellPackages.ghcWithPackages (p: [p.beam-core p.beam-sqlite p.text]))'` command (almost, I didn't have text in my cabal file).

I can just run `nix-shell` now, it will use shell.nix by default, and I'll get the same error.

## Using latest beam-core from git

So by luck, I noticed when I accidentally executed `cabal2nix` with no parameters that it can do things like:
```
  Recognized URI schemes:

    cabal://pkgname-pkgversion     download the specified package from Hackage
    cabal://pkgname                download latest version of this package from Hackage
    file:///local/path             load the Cabal file from the local disk
    /local/path                    abbreviated version of file URI
    <git/svn/bzr/hg URL>           download the source from the specified repository
```
That means I can just call cabal2nix on the git clone url right?
```shell
[cody@nixos:~/code/beam-minimal-newtype-problem-repro]$ cabal2nix git@github.com:tathougies/beam.git > beam.nix
error: unable to download 'git@github.com:tathougies/beam.git': URL using bad/illegal format or missing URL (3)
Initialized empty Git repository in /tmp/git-checkout-tmp-ycaxCEHw/beam/.git/
remote: Enumerating objects: 274, done.
remote: Counting objects: 100% (274/274), done.
remote: Compressing objects: 100% (238/238), done.
remote: Total 274 (delta 20), reused 89 (delta 10), pack-reused 0
Receiving objects: 100% (274/274), 1.18 MiB | 1.21 MiB/s, done.
Resolving deltas: 100% (20/20), done.
From github.com:tathougies/beam
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is ff6d16daa189355db4cf24e90d8173768c1418bb
path is /nix/store/grxnkp115a3i4cln9j08gpwf6ks677fl-beam
git human-readable version is -- none --
Commit date is 2020-03-05 21:34:59 -0500
hash is 11f1nrw3s7ihf3lyskjx1mdfi4s5d3rfn0fwwmcc8xl2dgjdlnk8
abort: repository git@github.com:tathougies/beam.git not found!
svn: E155007: '/home/cody/code/beam-minimal-newtype-problem-repro/git@github.com:tathougies/beam.git' is not a working copy
failed to open trace file: [Errno 2] No such file or directory: '/homeless-shelter/.bzr.log'
bzr: ERROR: Unsupported protocol for url "git@github.com:tathougies/beam.git"
cabal2nix: user error (Failed to fetch source. Does this source exist? Source {sourceUrl = "git@github.com:tathougies/beam.git", sourceRevision = "", sourceHash = UnknownHash, sourceCabalDir = ""})

```
Hmm, okay let's try the https url then (note though that by default most developers will probably have git:// urls selected by default):
```
[cody@nixos:~/code/beam-minimal-newtype-problem-repro]$ cabal2nix https://github.com/tathougies/beam.git > beam.nix
[0.1 MiB DL]
*** parsing cabal file: https://github.com/tathougies/beam.git: openBinaryFile: does not exist (No such file or directory)
Initialized empty Git repository in /tmp/git-checkout-tmp-OLvN5dsF/beam/.git/
remote: Enumerating objects: 274, done.
remote: Counting objects: 100% (274/274), done.
remote: Compressing objects: 100% (238/238), done.
remote: Total 274 (delta 20), reused 89 (delta 10), pack-reused 0
Receiving objects: 100% (274/274), 1.18 MiB | 1.51 MiB/s, done.
Resolving deltas: 100% (20/20), done.
From https://github.com/tathougies/beam
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is ff6d16daa189355db4cf24e90d8173768c1418bb
path is /nix/store/grxnkp115a3i4cln9j08gpwf6ks677fl-beam
git human-readable version is -- none --
Commit date is 2020-03-05 21:34:59 -0500
hash is 11f1nrw3s7ihf3lyskjx1mdfi4s5d3rfn0fwwmcc8xl2dgjdlnk8
abort: 'https://github.com/tathougies/beam.git' does not appear to be an hg repository:
---%<--- (text/html; charset=utf-8)






<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
  <link rel="dns-prefetch" href="https://github.githubassets.com">
  <link rel="dns-prefetch" href="https://avatars0.githubusercontent.com">
  <link rel="dns-prefetch" href="https://avatars1.githubusercontent.com">
  <link rel="dns-prefetch" href="https://avatars2.githubusercontent.com">
  <link rel="dns-prefetch" href="https://avatars3.githubusercontent.com">
  <link rel="dns-prefetch" href="https://github-cloud.s3.amazonaws.com">
  <link rel="dns-prefetch" href="https://user-images.githubusercontent.com/">



  <link crossorigin="anonymous" media="all" integrity="sha512-5Bs4ERl99/u2AUfpOZF2F0cdfNby7+Vd9teUshXUBPo5CjwECR7IAEf+weI/eCk5tF7K1h3O8hd8k0+P/HePeg==" rel="stylesheet" href="https://github.githubassets.com/assets/frameworks-e41b3811197df7fbb60147e939917617.css" />
  <link crossorigin="anonymous" media="all" integrity="sha512-iXrV/b4ypc1nr10b3Giikqff+qAx5osQ0yJRxHRDd8mKFefdMtEZ0Sxs1QysJxuJBayOKThjsuMjynwBJQq0aw==" rel="styleshee
---%<---
!
```
No luck there either it seems. Luckily since i've ran into this before, I know that beam is a repo with multiple cabal projects and cabal2nix might not handle those.

Let's go checkout the [cabal2nix issues](https://github.com/NixOS/cabal2nix/issues/440).

It looks like someone shares my issues in NixOS/cabal2nix#440

[Support cabal.project files #286](https://github.com/NixOS/cabal2nix/issues/286) is likely the one biting me now I think. I just verified beam does in fact have a [cabal.project file](https://github.com/tathougies/beam/blob/master/cabal.project).

"Until this ticket gets an implementation the solution is to use stack2nix?" - said [one commenter](https://github.com/NixOS/cabal2nix/issues/286)

I suppose I could try using stack2nix, nix makes it easy to try those things out with nix-shell.

## Trying stack.nix workaround since cabal2nix doesn't work with cabal.project

So now I'm at a new tool and learning how it works. I'll note that `stack2nix` has taken 3-4 minutes by now, I guess the reason may be that it uses a different GHC version than 8.8.3 I use?

Oh no :(
```
Setup: Encountered missing or private dependencies:
Cabal >=2.0.0.2 && <2.5,
base >=4.9 && <4.13,
distribution-nixpkgs >=1.1 && <1.3,
optparse-applicative >=0.13.2 && <0.15,
regex-pcre >=0.94.4 && <0.95

builder for '/nix/store/hrz327wypldjrkbj2c3j3nsdhi7rfyd7-stack2nix-0.2.3.drv' failed with exit code 1
error: build of '/nix/store/hrz327wypldjrkbj2c3j3nsdhi7rfyd7-stack2nix-0.2.3.drv' failed
```
I guess I can't do that one.

## I know about this niv dependency thing... maybe it can help

I learned about [niv](https://github.com/nmattia/niv) some time back and it seemed very nice. I had a hang-up I don't remember and couldn't put more time in at the moment.

Let's install it:
```
$ nix-env -iA niv -f https://github.com/nmattia/niv/tarball/master \
    --substituters https://niv.cachix.org \
    --trusted-public-keys niv.cachix.org-1:X32PCg2e/zAm3/uD1ScqW2z/K0LtDyNV7RdaxIuLgQM=
warning: ignoring untrusted substituter 'https://niv.cachix.org'
warning: ignoring the user-specified setting 'trusted-public-keys', because it is a restricted setting and you are not a trusted user
unpacking 'https://github.com/nmattia/niv/tarball/master'...
installing 'niv-0.2.13'
building '/nix/store/46caknkivrcpi3x2yj3dwymhq7kb8hjj-user-environment.drv'...
error: packages '/nix/store/na2q08zpv9l2kxm5xs7ajvykhpws6656-home-manager-path/bin/niv' and '/nix/store/1adlf6i681hki2mmn4glmdi3is796qhy-niv-0.2.13/bin/niv' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/46caknkivrcpi3x2yj3dwymhq7kb8hjj-user-environment.drv' failed with exit code 1
error: build of '/nix/store/46caknkivrcpi3x2yj3dwymhq7kb8hjj-user-environment.drv' failed
````

Oh no! Wait... That's just an error because I've already installed it with home-manager. I had many battles with this priority issue before understanding I should just uninstall packages everywhere and try again. A better error message would go a long way here I think.

Okay, since I have niv... (Actually I'm out of time for now, will continue this at a later time)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83383
