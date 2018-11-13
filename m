From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Tue, 13 Nov 2018 14:14:18 +0000
Message-ID: <50301.c438280194@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-438280194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `allowUnfree` in tests

So we can disable the 'unfree' tests, with the method of disabling depending on the outcome of your question what license these tests should be considered as having.
To run those tests manually, the user can simply pass `allowUnfree` into the Nixpkgs invocation that produces the `pkgs` in `pkgs.nixosTests`.
So (3) seems can be solved.

> ### Fixing tests

The solutions for fixing the actual machines in the tests are provided by (1), (2) and the paragraph above.

> Now, do I read correctly that this proposal is mostly changes to the tests themselves, and that it would fix all-tests.nix by making it actually respect its expected interface, ie. use its pkgs argument as the package set to use instead of relying on re-importing it?

The test definitions themselves (such as `tests/nginx.nix`) need to be changed slightly to allow injecting the test runner instead of always calling `make-test.nix`. `make-test.nix` will be the default, so you can just `nix-build` these tests.
I don't expect any problems replacing `make-test.nix` by `pkgs.nixosTest` after fixing the machines, but I haven't tried it yet.

> ### nixosTests

Your analysis seems correct and what you suggest is roughly what needs to be done in `all-tests.nix` and related files.

### Plans

I'm a little busy, but I'll try to make a PR for this soon.

If you feel like improving the "top-level" Nixpkgs and NixOS interfaces, have a look at #49765 in the meantime ;)

### Future use in NixOS jobs?

(Skip this for now)
In theory, NixOS could reuse `pkgs` in `pkgs.nixosTest` to achieve an evaluation speedup, but I'd rather try not to change the way NixOS calls `all-tests.nix` for now. I also think we should have some tests that exercise the 'normal' `modules/misc/nixpkgs.nix` functionality, so perhaps `all-tests.nix` should then have access to two runners: an efficient one and a 'standalone' one.
