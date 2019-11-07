From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghc` does not support Unicode, reports locale encoding ASCII.
Date: Thu, 07 Nov 2019 04:01:54 +0000
Message-ID: <64603.c550681799@nixpkgs.nixlore.dev>
In-Reply-To: <64603@nixpkgs.nixlore.dev>
References: <64603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64603#issuecomment-550681799
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, just in case you're curious, here is an explanation of text encoding stuff for GHC:

https://www.stackage.org/haddock/lts-7.14/base-4.9.0.0/System-IO.html#g:23

Here's the `localeEncoding` function I use above:

 https://www.stackage.org/haddock/lts-7.14/base-4.9.0.0/System-IO.html#v:localeEncoding

Under the hood, this appears to be using iconv:

https://www.stackage.org/haddock/lts-7.14/base-4.9.0.0/src/GHC-IO-Encoding-Iconv.html

-----------------------------------------------------------------------------------------------

If I were to try to bisect this, I'd look for some change in how glibc or iconv is being handled that has occurred in the past couple months.  Or maybe even some direct change to ghc.
