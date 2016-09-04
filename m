From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Sun, 04 Sep 2016 06:24:07 +0000
Message-ID: <17886.c244586598@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-244586598
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp, can you explain how overrideDerivation can be used to remove an attribute? Also, since AFAIK `mkDerivation` does not expose its original input attrs, I am not aware of any existing function/way/idiom to do the same thing as `overrideAttrs`, which is why I added it.

The reason I have put it with the `cmakeFlags` changes is because the `cmakeFlags` changes don't play well with `overrideDerivation`.  The goal of using sets is to be able to override `cmakeFlags` with this kind of a function:

``` nix
(oldAttrs: rec {
  cmakeFlags = oldAttrs.cmakeFlags // {
    some_cmake_flag = true;
  };
})
```

`mkCmakeFlags` renders the input `cmakeFlags` attrset to `mkDerivation` to a string in the actual derivation. Hence, when using `overrideDerivation`, `oldAttrs.cmakeFlags` will be a string, which doesn't work with `//`. However, `overrideAttrs` will pass the original `cmakeFlags` attrset, which works properly.

Please take a closer look at the changes I made, including the commit messages, and let me know if something is still unclear. I am happy to put `overrideAttrs` into a separate patch, but I wanted to include here with `cmakeFlags` as a motivating case study for its existence.
