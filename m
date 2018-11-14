From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Wed, 14 Nov 2018 07:56:52 +0000
Message-ID: <50301.c438570791@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-438570791
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Sounds great, thank you!

About the way NixOS calls `all-tests.nix`, as I split `all-tests.nix` out of `release.nix` only a few days ago I think there's no better time than now to change it if it needs to :)
But I also think that if `pkgs.nixosTest` means that the tests will actually use [their `pkgs` argument](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/make-test.nix#L3) without re-importing `nixpkgs`, then the evaluation-time gains should come in immediately: the refactor of `release.nix` to `all-tests.nix` already included passing the same imported `nixpkgs` as the `pkgs` argument (see commit message https://github.com/NixOS/nixpkgs/commit/83b27f60ceff23967e477c90bef8e78cc96d50a2, though I was wrong in that it actually only went from including `nixpkgs` twice per test to including it once per test plus twice globally). So the gain should come for free! Leading to actually including `nixpkgs` twice globally, and not once more per test.

@LnL7 

I think we totally agree that `nix-build nixos/tests/virtualbox.nix --arg enableUnfree true` makes the most sense for manually running the tests. The question is more for ofborg (which currently runs approx. `nix-build nixos/release.nix -A tests.virtualbox`), hydra (same thing but via `release-{small,combined}.nix`) and `meta.tests`, all of which “need to” take defaults and can't pass additional arguments.

For all these, re-using the already-existing `nixpkgs` would be a gain both in purity (`nixpkgs` importing does quite some impure stuff, and even though `restrict-eval` prevents most or all of it most users won't run local builds as `restrict-eval`, so it impacts `meta.tests`) and evaluation time (importing `nixpkgs` was ~3s on my computer last I checked, multiplied by the number of tests that need to be run).

But this doesn't prevent keeping the dual-interface `all-tests.nix` / direct `nix-build`, with tests taking in either a `pkgs` argument or fetching it themselves with the arguments they get provided :)
