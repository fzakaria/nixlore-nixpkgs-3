From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get Nix to be a supported language on travis-ci
Date: Mon, 20 Jun 2016 17:53:34 +0000
Message-ID: <15749.c227218004@nixpkgs.nixlore.dev>
In-Reply-To: <15749@nixpkgs.nixlore.dev>
References: <15749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15749#issuecomment-227218004
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly skipping this part: https://github.com/NixOS/nix/blob/master/scripts/install-nix-from-closure.sh#L92-128. It mainly just pollutes the logs with something that isn't very useful for one-time installs.

So, I'm thinking that the NixOS evaluation thing should be left in there. So nixpkgs .travis.yml will eventually look something more like:

``` yml
# .travis.yml
language: nix
matrix:
  include:
    - env: TASK="verify tarball"
      os: osx
    - env: TASK=pr
      os: osx
    - env: TASK="verify tarball options"
      os: linux
    - env: TASK=pr
      os: linux
      sudo: required
      dist: trusty
cache:
  directories:
    - /nix/
script: ./maintainers/scripts/travis-nox-review-pr.sh $TASK
```

``` sh
#!/usr/bin/env sh
# ./maintainers/scripts/travis-nox-review-pr.sh

set -ev

while test -n "$1"; do
  case "$1" in
    verify)
      echo "=== Verifying that nixpkgs evaluates..."
      nix-env -f. -qa --json
      shift
    ;;
    options)
      echo "=== Checking NixOS options"
      nix-build nixos/release.nix -A options --show-trace
      shift
    ;;
    tarball)
      echo "=== Checking tarball creation"
      nix-build pkgs/top-level/release.nix -A tarball --show-trace
      shift
    ;;
    lint)
      # TODO
    ;;
    pr)
      if [[ $TRAVIS_PULL_REQUEST == false ]]; then
        echo "=== Not a pull request"
      else
        echo "=== Checking PR"
        nix-shell -p nox --run "nox-review pr $TRAVIS_PULL_REQUEST"
      fi
      shift
    ;;
    *)
      shift
    ;;
  esac
done
```

This will use the "container-based" Travis worker which may cause some unplanned issues: https://docs.travis-ci.com/user/ci-environment/#Virtualization-environments vs Trusty. Specifically, boots should be faster but there will also be less memory available. I'm thinking if we can get caching to work properly, we won't run into as many "out of space" issues.
