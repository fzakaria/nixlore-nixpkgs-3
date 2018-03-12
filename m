From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Mon, 12 Mar 2018 14:37:26 +0000
Message-ID: <36785.c372331637@nixpkgs.nixlore.dev>
In-Reply-To: <36785@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#issuecomment-372331637
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas done, I have just one (possibly stupid) question: what *exactly* do you want to achieve with `makeOverridable`? I requires to args (`func`, `args`), but only one is given, so we return a partially applied function to `callPackage`. Now `callPackage` expects a function to return the derivation, however we have a nested partial function, so the end evaluation won't work.

```nix
{ lib }:
let
   wrapper = { stdenv, ... }: stdenv.mkDerivation {};
in lib.makeOverridable wrapper
```

The solution you proposed wouldn't work either as `makeOverridable` expects a function at first and not a derivation.
Could you please specify more detailed what you'd love to see in `wrapper.nix` (what's your concrete use-case?), then I might be able to find a suitable solution :)
