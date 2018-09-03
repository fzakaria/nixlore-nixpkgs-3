From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Mon, 03 Sep 2018 17:33:07 +0000
Message-ID: <45933.c418166662@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-418166662
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a bug, WONTFIX.

> hasOtherAttrExtended = lib.extendDerivation true { attr = 3; } hasOtherAttr;
> hasOtherAttrOverride = lib.overrideDerivation hasOtherAttrExtended (orig: {});

The problem is that you're only supposed to call `extendDerivation` over plain builtin `derivation`s. It's not designed to be called over its own result, in particular, over the results of `stdenv.mkDerivation` and `overrideDerivation`. (Nix lacks types, so the problem here is that we can't express that fact in the code explicitly without losing some good chunk of performance (`extendDerivation` is a very hot function).) Note that if you look at the source of `overrideDerivation` carefully, you'll notice that it unwraps the given derivation's original `drvAttrs`, and rewraps that into new builtin `derivation` before using `extendDerivation`. That's not an accident.

In your use case, if you want to override passthru, you are expected to do something like

> hasOtherAttrOverrideP = hasOtherAttr.overrideAttrs (orig: { passthru = orig.passthru // { attr = 3; }; });

The documentation can be improved, though, I agree.
