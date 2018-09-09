From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Sun, 09 Sep 2018 01:31:09 +0000
Message-ID: <45933.c419684119@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-419684119
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I just don't understand how `passthru` works - the general passthru mechanism adds attributes to the result without changing the derivation's output hash, doesn't it?

Yes.

> So can't that be extended to add a `passthru` attribute as well?

Yes. It does that too already. See the bottom of `pkgs/stdenv/generic/make-derivation.nix`.

> Is there any harm in also adding `passthru` as a native derivation attribute? 

However, now I think I see what you meant there. You see, `drv = derivation x` implies `drv.drvAttrs == x`, there's no middle ground there, either it's in the `drvAttrs` and influences the hash, or it does not and hence `overrideDerivation` doesn't know about it. Introducing a middle ground like your PR does will multiply nix memory consumption for the whole of nixpkgs.

However, I do see your point ("it's strange that `lib.overrideDerivation` is in a public API, but it does something strange to `passthru`s if you naively consider them to be part of derivations") and I do agree that something needs to be done about that. I'm inclined to say "lets just replace all `overrideDerivation` calls with `overrideAttrs`" and deprecate and then remove the former (which is best, semantically speaking), but I'm not sure if `overrideAttrs` can be made as efficient as `overrideDerivation`. I thought through four immediate ideas on how to do that, but all of them turned out to be meh. Now I have to wait for the background brain to come up with something better.
