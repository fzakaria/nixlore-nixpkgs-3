From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Thu, 20 Jul 2017 23:13:24 +0000
Message-ID: <24692.c316856374@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-316856374
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I would expect that we need to add a few `--ghc-option=-optl-lm` here and there.
> 
> @basvandijk I think those -lms should then be integrated into the upstream cabal packages, as that is the clean way to do it.

I have now confirmed that `--ghc-option=-optl-lm` **should not be used**.

It wil pass it also to those linker invocations that create the individual Haskell module `.o` files, which will then fail with e.g.

```
/nix/store/iz98xp5p48jayn034wq89y30plpx5xns-binutils-2.27/bin/ld.gold: fatal error: cannot mix -r with dynamic object /nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib/libm.so.6
```

in some cases.

Putting `extra-libraries: m` into the `executable` section of the `.cabal` file is the only working solution (or more precisely, any library that uses functions from `libm`, but note that is hard to determine because nothing in the toolchain will complain when you forget it on a `library` that uses function from `libm`, so you'll only get missing symbols at the link of the final executable).
