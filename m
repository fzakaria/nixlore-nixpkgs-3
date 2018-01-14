From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 14 Jan 2018 18:31:05 +0000
Message-ID: <33057.c357531426@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-357531426
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nitpick: I suggest that we remove `addPassthru`, as we flipped it, it seems unlikely to be used outside nixpkgs (two call sites there), and `extendDerivation true` is easy enough.  (In any case, we should mention it in 18.03 release notes.)  What do you think?

I'm ok either way, but, personally, I would deprecate it first and remove on 18.03 (trivial enough to be removed soon, but its rather annoying when evaluation suddenly breaks on update).

To continue from https://github.com/NixOS/nixpkgs/commit/41661833bfe7fcc5f364f3bb8ee696ac0fc63d08#commitcomment-26846394

> `checkMetaRecursively = true` by default  was dismissed because of `nix-env -qa` performance &ndash;
> that's an intrinsic problem that can't really be fixed even in nix itself (at least not easily; it's
> just lots of work to check everything).  However, I *do* want it for the checks that @GrahamcOfBorg
> is running on every PR (soon-ish).

While its true that 2x slowdown might be too slow for `nix-env -qa` where its has to check all the packages (though, I'm just biting the bullet here, since I usually want more precise results), I think it is totally ok to be recursive by default for the manual build where its checks only a few (< 10 right now in SLNOS, maybe couple hundred eventually).

Since `nix` without NixOS/nix#1771 doesn't look at `meta.evaluates` everything with this PR looks ok to me in this regard.

But I agree that `checkMetaRecursively = true;` by default is not the best idea when combined with NixOS/nix#1771.

Well, another, less stateful, solution to this is to remove `checkMetaRecursively` and to add `meta.evaluatesRecursively` or something similar. This way `checkMetaRecursively` can be made into an option for manual's builder and NixOS/nix#1771 can simply provide another flag to change it per-evaluation.

>> Moreover, I think it still makes sense to have both 0720ca5374bebb68048f6cc2532b06a5638e88e0 and bf15abecd64ed553fd865f26cd0bb20e93a8429e even in the presence of `tryEval` because `tryEval` would be expensive. I would just do `checkMetaRecursively = true` by default and fix all cases like
>>
>> > For example, if one uses `preConfigure = ''foo bar ${package} baz''`.
>>
>> by adding those `${package}`s to `nativeBuildInputs`. Maybe I would go even further and call all such cases "a bug" and automate to check for cases where `tryEval` and `meta.evaluates` disagree.

> I wouldn't expect `tryEval foo` to be noticeably more expensive than `assert foo`, but I haven't tried.

Ah, this kind of `tryEval`. What would be the `foo` for this use case then? If you want precise results what could you evaluate except `tryEval package.outPath`?

In the quoted piece of mine I proposed to just check that `tryEval package.outPath` evaluates iff `meta.evaluatesRecursively` and mark all the places where it does not to be bugs.
