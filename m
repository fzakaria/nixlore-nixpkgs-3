From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building cabal-install fails with "duplicate symbols" error
Date: Tue, 10 Mar 2015 22:27:46 +0000
Message-ID: <6741.c78162264@nixpkgs.nixlore.dev>
In-Reply-To: <6741@nixpkgs.nixlore.dev>
References: <6741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6741#issuecomment-78162264
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this, but it doesn't have much information: http://www.fatvat.co.uk/2010/10/duplicate-symbol-myinetntoa-when.html

Judging by HsNet.h, it looks like all the symbols in question have an `INLINE` CPP macro in front of them, and thus aren't really intended to show up as symbols at all (since their implementation is in a header file!)

If I were to guess, that `INLINE` isn't expanding properly and is causing any files to import HsNet.h to define the function, causing the duplicate symbol error.

The relevant code:

``` c
#ifndef INLINE
# if defined(_MSC_VER)
#  define INLINE extern __inline
# elif defined(__GNUC__)
#  define INLINE extern inline
# else
#  define INLINE inline
# endif
#endif
```

which doesn't seem unreasonable. Perhaps `INLINE` comes defined (to some nonsense) from somewhere else?
