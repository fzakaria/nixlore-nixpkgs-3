From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 21:31:18 +0000
Message-ID: <57123.c529021016@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-529021016
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I don't think we need all these new types by just not supporting setting `packageOverrides` multiple times, which is totally okay because this wasn't supported previously either.

That's not the only problem it solves, it also allows to do stuff like https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472950968

> `packageOverrides`-like ways are kind of deprecated anyways too, we don't need to extend their support by giving new features

Weeell, you see, IMHO the example in https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472950968, as noted above, actually gets the whole `overlays` thing into quite a pickle.

With properly typed `packageOverrides`, as in this PR, you don't really need `overlays`, you can just tie the knot over `pkgs` as https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472950968 does, which makes `packageOverrides` equivalent to `overlays`.

Moreover, consider this:

- the `overlays` attribute of nixpkgs seems like a part of `config` to me (it configures nixpkgs after all, moreover `grep 'inherit.*overlays'` shows that it _always_ gets inherited together with `config`, thus, IMO, it should be a part of `config`),
- `config` already has `packageOverrides`,
- which, given these changes, can express the same things as `overlays` without `overlays`.

That is to say, the `overlays` attribute of nixpkgs is just a list of `functionsTo (functionsTo (lazyAttrsOf whatever))` that gets merged and tied in a recursive knot using custom code instead of the normal `merge` function of the `lib.types` type it, semantically, has.

Therefore, IMHO, at the very least, we should move `overlays` into `config` (thus, probably, requiring all these new types, unless there's a way to fix the default ones to be more lazy) making `overlays` and `packageOverrides` into slightly different variants of the same thing. Either one of those can then be deprecated, but it is not so obvious to me which one should be deprecated, since by following a bit extended suggestion by @danbst above, we can just make all the files in `~/.nixpkgs/config/` into NixOS modules, thus getting everything else that `overlays` do with custom code for absolutely free for both NixOS and non-NixOS uses of Nixpkgs.

The rest are good suggestions, I'll use them (and the ones by @danbst) when making the v2 of this. Thanks.
