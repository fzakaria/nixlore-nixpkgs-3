From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 23 May 2019 01:40:54 +0000
Message-ID: <43795.c495035217@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-495035217
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** I've now pushed the big update mentioned above to [static-haskell-nix](https://github.com/nh2/static-haskell-nix/) `master` (main commit https://github.com/nh2/static-haskell-nix/commit/04029bc592e4c6e94490b69bb79c8afa603203c0), including many fixes.

* Many older hacks were removed because my nixpkgs PRs were merged that fix them.
* GHC 8.6.* compatibility.
* Many of the nasty `*_static` overrides went away because of the switch to overlays.
* The project should now be much better to understand.
* The project should now be a lot easier to upstream into `nixpkgs`.
* I've filed #61575 for a first part to upstream.
* A flag to compile everything with `-O0` is now available for faster building.
* The set of non-working Stackage executables [shrunk](https://github.com/nh2/static-haskell-nix/issues/4#issuecomment-495032656) from `37` -> `29` many.
* A new wrapper `static-stack2nix-builder` was added to make building `stack` based probjects much easier.

Concrete example for [stack](https://github.com/nh2/static-haskell-nix/blob/725ceb2479637b3b3ab29298a1bc0e48c54984c9/static-stack/default.nix) being built with the new `static-stack2nix-builder`; slightly simplified, all that is needed is:

```nix
# Builds a static `stack` executable from a stack source dir.
#
# Usage:
#
#     $(nix-build --no-link -A run-stack2nix-and-static-build-script)
let
  upstreamNixpkgs = import ../nixpkgs {};

  static-stack2nix-builder = import ../static-stack2nix-builder/default.nix {
    cabalPackageName = "stack";
    normalPkgs = upstreamNixpkgs;
    compiler = "ghc822"; # matching stack.yaml
    hackageSnapshot = "2019-05-08T00:00:00Z"; # pins e.g. extra-deps without hashes or revisions
    stack2nix-stack-project-dir = /path/to/stack/source; # where stack.yaml is
  };
in
  static-stack2nix-builder
```
