From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Wed, 27 Apr 2016 20:07:18 +0000
Message-ID: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### New summery

Ok, this is last general purpose cleanup from me before going into the nitty-gritty details of cross compiling. The basic issue is despite my changes so far *almost* but not quite break the top-level stdenv cycle. This breaks the cycle, *and* cuts down on the partial application magic that can make it hard to figure out where an argument comes from.

This PR has been tested with my usual gist
```sh
nix-instantiate --eval -E 'import (builtins.fetchTarball https://gist.github.com/Ericson2314/fc745290db68b20235bdc457961b3658/archive/master.tar.gz) {}' -A testsPass
```
now extended to also check ghc's linux and darwin hashes in addition to cross + custom stdenv stuff. It should also pass travis--I ran the nox script locally.

In the process of cleaning up the default args used for testing, I added a builtins trace as they should never be triggered in production.

### Original Post

This grew out of the, ahem, tamer of my ideas in #10874. The basic idea is that `top-level/default.nix` is now only responsible for building a single bootstrapping phase, and since stdenvs control the bootstrapping, they are solely responsible for calling `top-level/default.nix` (well, with the exception of the final phase, since that isn't composed in a stdenv-specific manner). Additionally config's `replaceStdenv` and the cross stdenv are now composed more like other stdenvs than the ad-hoc way they were before.

While this doesn't really solve any problem on its own, it should lay a better foundation for feature work. See the comments in #14965 for how the phasing for the cross stdenv helps for example. Also, some of the more ambitious proposals of #10874 should similarly be assisted.

I tested (a few arbitrary) package paths stayed the same on Nixos. I verified the same for cross-compiling before I rebased onto the newly-bumped nixos-unstable, but post-rebase, cross-compiling seems to be broken for reasons unrelated to this.

The biggest problem with this is now the pkg hierarchy makes less sense: `top-level` isn't really the top-level and theirs a few more wrapper files. I'd gladly move things around (`phase-top-level`?) but not sure what the best way forward is.

I view this the spiritual successor of #14000, and as such, I tried to mimic @nbp's method of breaking this up into little commits to make it easier to review.

CC @vcunat @Mathnerd314 @nbp 

[PS: @nbp while you weren't involved in the #10874 discussion, this (hopefully just syntactically) conflicts a fair amount with @10874 hence the CC.]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15043
base-commit: 69bee1b361afdd4e5348c210c9253995c8cb171a
