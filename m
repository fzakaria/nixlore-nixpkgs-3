From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.grammatical-parsers: unmark broken
Date: Sat, 19 Oct 2019 23:00:00 +0000
Message-ID: <71383.c544204137@nixpkgs.nixlore.dev>
In-Reply-To: <71383@nixpkgs.nixlore.dev>
References: <71383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71383#issuecomment-544204137
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame Can you change the merge base into the `haskell-updates` branch, instead of `master`?  Also, you might want to go ahead and just rebase your commit on top of `haskell-updates`.  That should make it a little easier for peti.

If you haven't seen it, you might want to check out the video on updating Haskell packages:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968

> there's a nondeterministic test failure that I haven't been able to replicate

As far as I am aware, non-deterministic test failures are generally not accepted into nixpkgs.  If you're sure this isn't actually a problem, you could mark the package `dontCheck`.  Here's an example of another package being marked like this:

https://github.com/NixOS/nixpkgs/blob/abf263fed7870e3b8cc6ecc115d778aad595ab89/pkgs/development/haskell-modules/configuration-common.nix#L51-L53

Please also report this test failure upstream and leave a link to it in a comment in the above file.  This will help the nixpkgs maintainers know when `dontCheck` can be removed.

(I tried compiling this and I ran into the test failing.)

Also, one last thing, as long as you'll be rebasing your changes on top of `haskell-updates`, you may want to change the commit message (and PR title) to be something like `haskellPackages.grammatical-parsers: mark unbroken`.  This is the recommended style in the [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) file.  Although some maintainers aren't strict about this at all.
