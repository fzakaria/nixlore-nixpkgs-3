From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Wed, 18 Nov 2026 17:56:24 +0000
Message-ID: <587419.c6986950221@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#issuecomment-6986950221
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118175624.J8FCMUiWVsqjzha_HsRT0-efZdtMvWIiAK8Kk6kh5Bs@z>

> Seems like the main difference of `leanPackages.lean4` is that it's patched so that the Lean LSP uses a wrapped `lake` instead of an unwrapped `lake`.

As I understand it, the issue is that `lake` looked for the `leantar` and `cadical` executables in the "unwrapped" `leanPackages.lean4`'s `$out/bin`.

I thought (incorrectly ^^') Lean would no longer shell out to `cadical` after https://github.com/leanprover/lean4/pull/15247. So my PR broke `bv_decide` for `leanPackages.lean4` (it was already broken on top-level `lean4` I think).

I've pushed [a commit](https://github.com/NixOS/nixpkgs/pull/587419/commits/da0de88daa837bbc72faf003d08ee83132e62869) to fix it and took `leanPackages.lean4`'s existing [`smoke.lean`](https://github.com/NixOS/nixpkgs/blob/0bff4e3fa5015c63da8da99c9e90b18387a88242/pkgs/development/lean-modules/lean4/default.nix#L141) test and ~made it run in the `installCheckPhase`~ plopped it in `lean4.passthru.tests`.
