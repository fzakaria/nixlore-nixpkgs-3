From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Thu, 03 Dec 2026 00:18:40 +0000
Message-ID: <555734.r6161379738@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#pullrequestreview-6161379738
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203001840.Xhimc-RoTMb0AY--txWaKLrqTrObCpeDi98msygmlHA@z>

Approved.

TL;DR: One derivation needs a minor fix, otherwise "this should all Just Work (TM)"

I finished testing this. Sorry for the amount of text, I wasn't sure how much to explain and how much to just assert.
For (x86_64-)linux, this is looking almost entirely good, unfortunately there appears to be very little overlap with the darwin rebuilds and I don't have a mac to test.

I'll roughly describe the process so you can catch any severe mistakes I hopefully didn't make.

Based on this branch rebased onto master, I tested in reverse by slowly disabling `strictDeps` from the root towards the leaf packages and comparing both versions at every step. The goal was to avoid rebuilds from changed dependencies but still be able to check and get rid of the largest rebuilds first.
To make this possible, I patched `buildEnv` to allow overriding `strictDeps` and some wrappers to pass `derivationArgs` and added modified helpers like `perl.withPackages'` that disable `strictDeps`.

I then went through the changed attributes in order of approximate rebuild count to reduce the total number of rebuilds from 12203 to 558 and threw a build machine at the rest.
Notably, by far the single biggest change came from `writePerl`, which has only one in-tree user (`jre-generate-cacerts`) and reduced rebuilds by ~9800 on its own.

After the builds finished, my comparison tool gave me ~60 attributes that didn't produce identical CA output. I went through them manually, reducing the impact to the following:

```
summary:
  total: 558
  eval_unfree: 40
  eval_insecure: 1
  eval_identical: 164
  build_both_broken: 1
  build_broken: 3
    nixosTests.simple-container
    sonic-pi
    tests.buildenv
  rewrite_identical: 346
  rewrite_changed: 3
    github-linguist {"out"}
    ibus-with-plugins {"out"}
    tests.nixos-functions.nixos-test {"out"}
```

Of the remaining listed attributes, five are irrelevant:
- `nixosTests.simple-container` fails because I don't have `auto-allocate-uids` enabled
- `tests.buildenv` fails `testStrictDepsCantBeOverriddenViaDerivationArgs`, which I deliberately broke
- `sonic-pi` I can't (re-)build on master either, looks unrelated. Only listed as broken because it could be substituted.
- `tests.nixos-functions.nixos-test` git commit in the manual and the initrd, which obviously can't be rewritten, embedded envs are identical
- `github-linguist` uses `./.` as source (containing the nix file), so it doesn't eval identically after disabling `strictDeps`, which then causes different order of generated samples, no `strictDeps` related changes

`ibus-with-plugins`, however, is an actual problem. The wrappers loose gsettings-schemas in `XDG_DATA_DIRS`. This needs `glib` in nativeBuildInputs.

Reviewed-by: rntpts <rntpts@users.noreply.github.com>
