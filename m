From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Fri, 18 Sep 2020 16:34:27 +0000
Message-ID: <20836.c694966864@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-694966864
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vojta001 As far as I can tell, this occurs when forking, and a pull request is not a prerequisite to a shared object space.

As an example, my only fork with commits diverging from master (without PR) is a minor tweak of [horst3180/arc-firefox-theme](https://github.com/horst3180/arc-firefox-theme), which adds a file `solarize.sh` in [ed478116201678989dae2b7d0e2d15140ec0bc97](https://github.com/tilpner/solarc-firefox-theme/commit/ed478116201678989dae2b7d0e2d15140ec0bc97). By plugging this into the tarball URL for the original repository, we can fetch my fork without me ever having made a PR to horst3180s repo:
```bash
$ curl -sL https://github.com/horst3180/arc-firefox-theme/archive/ed478116201678989dae2b7d0e2d15140ec0bc97.tar.gz | tar tz | grep solarize
arc-firefox-theme-ed478116201678989dae2b7d0e2d15140ec0bc97/arc-firefox-theme/chrome/browser/sass/solarize.sh
```
This extends to the `.patch` and `.diff` endpoints, which are sometimes used to pick specific commits as patches. [Example](https://github.com/horst3180/arc-firefox-theme/commit/ed478116201678989dae2b7d0e2d15140ec0bc97.patch)

This doesn't really change the situation, checking every PR of a project was already unacceptable, I only mention this to prevent a conclusion of *"There are no PRs against project Foo, so I don't need to check the commit revision"*.

As for scanning nixpkgs for these, I don't have a full solution. By modifying `find-tarballs.nix`, we can output the URLs of any derivation with `url` or `urls` attributes (careful, ~11GB RAM usage during testing):

  **find-urls.nix** (Click to expand!)
```nix
with import <nixpkgs> { };
with lib;

{ expr }:

let

  root = expr;

  urls = map
    (drv: drv.urls or [ drv.url ])
    urlDependencies;

  urlDependencies =
    filter
      (drv: isDerivation drv && (drv ? url || drv ? urls))
      dependencies;

  dependencies = map (x: x.value) (genericClosure {
    startSet = map keyDrv (derivationsIn' root);
    operator = { key, value }: map keyDrv (immediateDependenciesOf value);
  });

  derivationsIn' = x:
    if !canEval x then []
    else if isDerivation x then optional (canEval x.drvPath) x
    else if isList x then concatLists (map derivationsIn' x)
    else if isAttrs x then concatLists (mapAttrsToList (n: v: addErrorContext "while finding tarballs in '${n}':" (derivationsIn' v)) x)
    else [ ];

  keyDrv = drv: if canEval drv.drvPath then { key = drv.drvPath; value = drv; } else { };

  immediateDependenciesOf = drv:
    concatLists (mapAttrsToList (n: v: derivationsIn v) (removeAttrs drv ["meta" "passthru"]));

  derivationsIn = x:
    if !canEval x then []
    else if isDerivation x then optional (canEval x.drvPath) x
    else if isList x then concatLists (map derivationsIn x)
    else [ ];

  canEval = val: (builtins.tryEval val).success;

in urls
```
We can now query (hopefully) all GitHub URLs used in nixpkgs without resorting to naive text search:
```bash
NIX_PATH=nixpkgs=channel:nixos-unstable nix-instantiate \
  --eval --json --strict ./find-urls.nix \
  --arg expr 'import <nixpkgs/maintainers/scripts/all-tarballs.nix>' \
  | jq -r '.[][]' | sort -u | grep github
```
From these, we can filter URLs with references to commits, and automatically check if the commit is contained in a specific repository, or perhaps present in a branch of it.

... or we could, if there was a cheap way to check membership/reachability of a git commit without a full clone. GitHub somehow lazy-loads the branch membership information when viewing a commit, but I couldn't find this information in either the v3 or v4 API. I looked at `git ls-remote` and `git fetch-pack`, and they didn't seem suited to even answering "Is this commit contained in this remote repository", let alone "Is this commit reachable via a branch of this remote repository". Then again, I'm only vaguely familiar with git internals, and there may indeed be a way.

Cloning every referenced repository probably isn't all that costly, but I would prefer a less resource-hungry (traffic and storage)
method of checking GitHub URLs in nixpkgs.
