From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: Unset `GHC_PACKAGE_PATH` after `$buildPhase`
Date: Fri, 22 Aug 2014 22:07:54 +0000
Message-ID: <3721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3721
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see http://lists.science.uu.nl/pipermail/nix-dev/2014-August/013906.html and the follow-up message. The main motivation is that when we run

`eval "$configurePhase" && eval "$buildPhase" && eval "$checkPhase"`, the tests will not run because `GHC_PACKAGE_PATH` is set and the whole build will fail.

As an example of this, `haddock` package has `doCheck = false;` even though there are no failing test-cases itself and it's a problem with how the builder does things.

My proposal is to either unset `GHC_PACKAGE_PATH` by default after `$buildPhase` or to document why we set it and why we can't unset it in general if that's the case.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3721
