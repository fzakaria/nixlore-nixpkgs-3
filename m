From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Mon, 21 Dec 2026 11:56:58 +0000
Message-ID: <604762.c7911216659@nixpkgs.nixlore.dev>
In-Reply-To: <604762@nixpkgs.nixlore.dev>
References: <604762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604762#issuecomment-7911216659
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221115658.dExuhtmMX78HimD81b9nTmr1QuOVcmcTLtUJP4uMUjc@z>

This *should* work for overriding anything not in `excludeDrvArgNames`... and that seems to be par for the course for custom builders in nixpkgs right now.

Technically, in `resholve.mkDerivation`, all the attrs listed in `excludeDrvArgNames` are copied into `passthru`, so they could be successfully overridden with `overrideAttrs` acting on `passthru` rather than the original attr. It's convoluted, but possible, to override everything, with the really common overrides like `src` working fine, and that seems "good enough for now" to me.

I feel like the right solution is to add functionality to `stdenv.mkDerivation` that takes a list of attrs to delete before the actual `derivation` call, and replace uses of `excludeDrvArgNames` with setting that attr. The values would also need to be read from `finalAttrs` rather than `args` in `extendDrvArgs` so that later overrides would be incorporated. But that's definitely outside the scope of this PR.
