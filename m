From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 03 Jan 2018 14:33:08 +0000
Message-ID: <33057.c355025805@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355025805
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, the motivation for this change is "I want to have #32424 reverted by #33006 because of the bug uncovered in the discussion of #33006." Then when I click on #32424 it leads me to "A rebase and a partial rewrite of #14860 which I can't reopen for some reason that implements #9306 (finally!)." It would be better to summarize those issues in the motivation...

Sorry to inform you, but the history behind this PR is rather long. I tried to summarize main points it below.

#9306 proposed to list related packages in `configuration.nix`. #14860 and #32424 are slightly different implementations of #9306.
#32424 was merged but then it was immediately reverted by #33006 because it conflicts with 08b8bc24cb818d78971f6cb941b7991e54c6971b that was commited between #32424 and #33006.

What the core of #32424 does: it feeds the names and metas of packages supplied in `mkOption.relatedPackages` field into the pretty-printer for the manual.
What 08b8bc24cb818d78971f6cb941b7991e54c6971b does: is it adds a `aarch64-linux` manual build.

The result is that manual on aarch64 tries to get names and metas of `relatedPackages` and fails because `check-meta` is too strict.

This PR was fixing that by making as much of `mkDerivation` as lazy as possible.

The problem with the latter change was that `nix-env -qa` assumed that `pkg.name` evaluation would fail iff the `pkg.outPath` evaluation would fail.
This, clearly, was incorrect even before any of my changes. For instance, if derivation's dependency fails to evaluate, but the derivation itself passes `check-meta` it will evaluate `.name` but fail to evaluate `.outPath`. That was discussed around #22277. I repeat, that bug is a problem even without any my changes. For instance, `nix-env -f ./default.nix -qa --description --argstr system aarch64-linux --show-trace | grep xen` gives slightly incorrect results (it lists `qemu-xen` which are unavailable on `aarch64`).

But this PR made this bug apparent because it makes `nix-env -qa` to list all broken packages.

> What's holding it up is that it adds complexity, requires a Nix change and adds a semantically dubious/unclear `meta.evaluates` attribute.

So, to recap. Right now: if you want precise results --- `nix-env` is broken, if you want to access derivation fields -- `stdenv.mkDerivation` is too strict.

What this version of this PR does: the same lazyfication thing as before, but now it also explicitly puts the `check-meta` result into `meta.evaluates` for all to see. It also adds `checkMetaRecursively` to better approximate the result of evaluating `.outPath`s.

What NixOS/nix#1771 does: it allows specify `nix-env -qa --pedantic` to get the precise results by evaluating all `.outPath`s (when you want them) and `nix-env -qa --all` for when you want to get results without _any_ (including implicit) filtering.
Finally, it makes `nix-env -qa` to look at `meta.evaluates` by default and to fallback to evaluating `.outPath` if the former is not available, making all the checks explicit.

Note, that if `meta.evaluates` is
> semantically dubious/unclear
then the current semantics of "`.name` access must do check-meta" at least as bad.

Ideally, `.outPath` evaluation would be dirt cheap and `nix-env` would just use it instead of all that crazyness. Similarly, ideally `nix` would simply provide `try` primitive that could catch evaluation errors of `try pkg.outPath` (and that would be dirt cheap too) which I would then use report to the users of the manual that given package is not available on their platform.

But I don't live in that world. In this world I have to provide `meta.evaluates` for the documentation purposes and to make `nix-env` look at it instead of evaluating `.outPath`s for performance reasons.
