From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Tue, 13 Nov 2018 13:18:18 +0000
Message-ID: <50301.c438262437@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-438262437
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your investigation!

#### `allowUnfree` in tests

For (3), I'd think neither hydra nor ofborg should build them. Currently we're kind of OK given none of them defaults to building them, but it does mean that it's currently possible to trigger some ofborg builds for unfree stuff by relaying through NixOS tests (cc @LnL7 in the absence of Graham, even though I don't really think it's that urgent an issue as ofborg never redistributes build products anyway).

That said, this question raises the proper question of what license these tests should be considered as having. Maybe it'd make sense to have them set `meta.license` to `unfree` in this case? This would both allow them to stay in `meta.tests` for easy human test, and avoid that either ofborg or hydra build them.

Now, if we want to do that, it will mean having a way to override `nixpkgs` with a custom `allowUnfreePredicate` before passing it to the test. I would hope it wouldn't be that hard to do, but… nixpkgs always finds a way to surprise me in this domain.

#### Fixing tests

I must say I'm not sure exactly what your point (b) entails. If I understand correctly, it is basically a replacement for `make-test.nix`, right? As such, it would require fixing all tests. This sounds like the best path forward to me too.

Ideally it would even handle the `allowUnfree` case as proposed above by propagating a non-`false` `allowUnfree` to setting `meta.license` to `unfree` in the “test” derivation.

Now, do I read correctly that this proposal is mostly changes to the tests themselves, and that it would fix [`all-tests.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/all-tests.nix) by making it actually respect its expected interface, ie. use its `pkgs` argument as the package set to use instead of relying on re-importing it?

#### `nixosTests`

If my analysis above is correct, I think it's compatible with `nixosTests`, which is basically just importing said `all-tests.nix` with the outer `pkgs` so that packages could easily depend on it for setting their `meta.tests`. As you didn't mention `nixosTests` in your latest message I'm not sure what your ideas for it currently are, sorry if that's already what you meant :)
