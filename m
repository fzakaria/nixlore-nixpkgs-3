From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghc` does not support Unicode, reports locale encoding ASCII.
Date: Fri, 08 Nov 2019 07:35:48 +0000
Message-ID: <64603.c551419489@nixpkgs.nixlore.dev>
In-Reply-To: <64603@nixpkgs.nixlore.dev>
References: <64603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64603#issuecomment-551419489
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out what is going on here.

Here's the explanation from the manual:

https://nixos.org/nixpkgs/manual/#locales

>  To allow simultaneous use of packages linked against different versions of glibc with different locale archive formats Nixpkgs patches glibc to rely on LOCALE_ARCHIVE environment variable.
>
> On non-NixOS distributions this variable is obviously not set. This can cause regressions in language support or even crashes in some Nixpkgs-provided programs. The simplest way to mitigate this problem is exporting the LOCALE_ARCHIVE variable pointing to ${glibcLocales}/lib/locale/locale-archive. The drawback (and the reason this is not the default) is the relatively large (a hundred MiB) size of the full set of locales. It is possible to build a custom set of locales by overriding parameters allLocales and locales of the package. 

My guess as to what is happening is as follows:

On Ubuntu, with older versions of nixpkgs, there was no locale archive provided by default, so GHC (really, iconv) falls back to the system locale archive in `/usr/lib/locale/locale-archive`.  The system locale archive has support for many different locales by default.  With newer versions of nixpkgs, there _is_ a locale archive provided by default, so GHC (really, iconv) uses it.  However, it is very small and only has support for the `C.UTF-8` locale.

On NixOS, with older versions of nixpkgs, there is a locale archive hardcoded somewhere with a bunch of locales provided by default.  With new versions of nixpkgs, NixOS explicitly sets the `LOCALE_ARCHIVE` env var pointing to somewhere with a bunch of locales available.

(I figured this out by running `locale` under `strace`, so it is possible it is not quite correct.)

So @kindaro, the solution to your problem is to do one of the following things:

1. Set `LOCALE_ARCHIVE` to point to either `${glibcLocales}/lib/locale/locale-archive` or your system locale archive at `/usr/lib/locale/locale-archive` (if you want to live dangerously).
2. Make sure you set `LC_ALL=C.UTF-8` before you run GHC.

@matthewbauer Is this explanation about right?
