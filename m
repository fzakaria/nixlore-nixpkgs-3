From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Mar 2019 17:32:43 +0000
Message-ID: <56227.c469775645@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-469775645
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>> Actually, it just struck me that `makeOverridable` can probably be made to work differently altogether. 
>>
>> Then `callPackage` should be transferred with each derivation, right?
>
> I would have that it would be just a single value passed in multiple places, which might end up being cheaper than what we have now. 
>
> Or maybe not — hard to guess in advance.

Yes, that's the general idea if we were to try to emulate the current API with it, but I think that wouldn't make much of a difference, regrettably, because `makeOverridable` doesn't do that much to a derivation before you `.override` the first time anyway, it just adds three thunks.

So, I think something like this would make more sense:

- Separate `callPackage` from `callWithScope` as noted before.

  Not only it would make something like #56110 easy (which I would like to make easy regardless of this PR because `mkUFDerivation` is the best thing we have at SLNOS yet, and it makes no sense to just throw it out until Nix has types+introspection, and `mkUFDerivation` uses the approach of #56110, just on a smaller scale), it would also significantly simplify `makeOverridable` as it wouldn't need to check if the argument is a function with all that follows.

  Since `makeOverridable` is very hot this should make nixpkgs evaluation significantly more efficient (I would expect, not tested yet) while keeping the API as before. Maybe it would even make sense to add even more versions of `callPackage` to remove all conditionals from there, i.e. make it absolutely trivial.

- Split away all cross-related stuff from `stdenv.mkDerivation` to make that one as cheap as possible for the hot path too.

These two together wouldn't make that much of difference on allocations, but I expect a significant boost for nixpkgs evaluation time.

Now, if we were willing to change the `.override` API, then I would do the following

- drop `makeOverridable` from `callPackage` completely, just add the path to the derivation there,

- call `makeOverridable` at call sites of `.override` (they should probably be the same function), when re-importing the derivation reuse `callPackage` available at the call site.

>> And I'm :-0.5: on doing it the way @Infinisil proposes because I feel like those `map`s just copy things around without justification.
>
> probably you talk about my proposal =) You already do `builtins.removeAttrs` and `(//)`, so it won't do more memory moves than it is already.

There's a difference, `removeAttrs` and `(//)` are local, once evaluated it will only store a single object, `map`ping twice is not, it will copy stuff. (It's not like it makes that much of a difference ATM, as there is only a small number of use-flags here, but still.)

>>> It might not seem to be controversial in this PR but I have a feeling it will get controversial if it gets its own PR. :)
>>
>> Just resurrect https://github.com/NixOS/nixpkgs/pull/56109/files and rename flag to `config.scopeOverrides`. That PR generated zero discussions, so I guess eveyrbody is fine with that. IMO such internals should be exposed (and we know SLNOS would be it's user). Maybe a little doc alongside `packageOverride` with a note in docs that it has similar to `packageOverrides` mass-rebuild consequences.
>
> Arguably that is because some people waited which will be the resulting discussion to actually pay attention to?

My thoughts exactly.

I'm not against resurrecting #56109, but it is kinda orthogonal to this issue of use-flags. It just so happens that for the current nixpkgs it makes sense to implement them on top of #56109.

If you think about it, #56109 by itself can be used as a cheap KISS replacement for overlays in cases when you don't care about extending the `pkgs`, i.e. when influencing the scope of `callPackage` is enough, which, IMHO, is 99.9% of the cases anyway. So I think it is reasonable to expect a long discussion on that feature alone anyway.

I will probably rebase this PR on top of an edited #56109, though, just to show the connection clearly.
