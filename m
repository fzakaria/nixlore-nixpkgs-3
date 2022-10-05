From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskell.lib.justStaticExecutables` doesn't seem to reduce closure size
Date: Wed, 05 Oct 2022 23:06:11 +0000
Message-ID: <42095.c1269085814@nixpkgs.nixlore.dev>
In-Reply-To: <42095@nixpkgs.nixlore.dev>
References: <42095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42095#issuecomment-1269085814
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This *is* a duplicate of that issue for pandoc (that issue is scoped to just pandoc, however!), but strip does not seem to fix it on my aarch64-darwin, while building a large (currently proprietary) binary with GHC-9.2.4.

Nixpkgs commit d6490a0bd9dfb298fcd8382d3363b86870dc7340

Paths to libraries that are affected (big app!):

```
/nix/store/cjwzzk4lwkzhl5d81ycxll46v7lkh04q-warp-3.3.21/etc
/nix/store/cjwzzk4lwkzhl5d81ycxll46v7lkh04q-warp-3.3.21/libexec/aarch64-osx-ghc-9.2.4/warp-3.3.21
/nix/store/cjwzzk4lwkzhl5d81ycxll46v7lkh04q-warp-3.3.21/share/aarch64-osx-ghc-9.2.4/warp-3.3.21
/nix/store/cjwzzk4lwkzhl5d81ycxll46v7lkh04q-warp-3.3.21/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4
/nix/store/cjwzzk4lwkzhl5d81ycxll46v7lkh04q-warp-3.3.21/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/warp-3.3.21-KgMrgV3QBolBwpD4
ttB2Wl
/nix/store/cjwzzk4lwkzhl5d81ycxll46v7lkh04q-warp-3.3.21/bin
/nix/store/rpva2yd70cisdq7a0w88b1s834m39llz-hs-opentelemetry-sdk-0.0.3.3/etc
/nix/store/rpva2yd70cisdq7a0w88b1s834m39llz-hs-opentelemetry-sdk-0.0.3.3/libexec/aarch64-osx-ghc-9.2.4/hs-opentelemetry-
sdk-0.0.3.3
/nix/store/rpva2yd70cisdq7a0w88b1s834m39llz-hs-opentelemetry-sdk-0.0.3.3/share/aarch64-osx-ghc-9.2.4/hs-opentelemetry-sd
k-0.0.3.3
/nix/store/rpva2yd70cisdq7a0w88b1s834m39llz-hs-opentelemetry-sdk-0.0.3.3/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4
/nix/store/rpva2yd70cisdq7a0w88b1s834m39llz-hs-opentelemetry-sdk-0.0.3.3/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/hs-opentele
metry-sdk-0.0.3.3-4okP8RUIhRPJ82kxo9f3AG
/nix/store/rpva2yd70cisdq7a0w88b1s834m39llz-hs-opentelemetry-sdk-0.0.3.3/bin
```
