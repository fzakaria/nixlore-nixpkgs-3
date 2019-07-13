From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 13 Jul 2019 04:26:43 +0000
Message-ID: <43795.c511087235@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-511087235
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Update](https://opencollective.com/static-haskell-nix/updates/ci-server-is-running): **Dedicated CI server is ready**.

Thanks to [our OpenCollective contributors](https://opencollective.com/static-haskell-nix#contributors) who [sponsored the build server](https://opencollective.com/static-haskell-nix/updates/build-server-funding-goal-reached), the dedicated Hetzner CI server for [static-haskell-nix](https://github.com/nh2/static-haskell-nix/) is now in operation.

* I have set up Buildkite with public access ([look here](https://buildkite.com/nh2/static-haskell-nix)) on it, which builds `master`, all branches, and trusted PRs.
  * It pushes all results to cachix, so can use the built binaries (see [README](https://github.com/nh2/static-haskell-nix/#binary-caches-for-faster-building-optional)).
  * (Buildkite doesn't run VMs, so one needs to take care to not run unreviewed code when building PRs.)
* I have also set up [Hercules CI](https://hercules-ci.com) on it.
  * Hercules doesn't have public access yet, so this will be completed once that feature is available.

This new setup is significantly faster:

* A no-op build on the dedicated Buildkite takes [~1 minute](https://buildkite.com/nh2/static-haskell-nix/builds/20) -- that's **13x faster** than [CircleCI](https://circleci.com/gh/nh2/static-haskell-nix/30). This is because CircleCI has to download GBs from Cachix on every build, while the dedicated builder keeps the nix store as persistent state.
* The dedicated Hetzner also has integer factors more CPU power, making non-no-op builds faster.
