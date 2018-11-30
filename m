From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on macOS fails with undefined symbols related to iconv.
Date: Fri, 30 Nov 2018 03:52:05 +0000
Message-ID: <46814.c443082296@nixpkgs.nixlore.dev>
In-Reply-To: <46814@nixpkgs.nixlore.dev>
References: <46814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46814#issuecomment-443082296
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all!

I believe I have found the issue here. We add the ```-liconv``` flag as a setup hook since 9e75fb5eb4f26de4e551137c3caaa78b9bf8b050. This is so that packages that don't explicitly add the liconv flag will work on macOS like they do on GNU Linux. But this breaks when GHC checks for libiconv with this check here:

https://github.com/ghc/packages-base/blob/master/configure.ac#L191

and our ```-liconv``` hack means that ```-liconv``` doesn't get into LDFLAGS. This is because it tries to compile a simple program & it works:

https://github.com/tpetricek/Haskell.Extensions.Base/blob/master/aclocal.m4#L214

But only in the builder! Once you have the unwrapped builder, things will break. This is why it will work in a nix-shell / nix-build but not outside of it. Anyway, I'm recompiling now, but should be able to get a PR soon & backport it to 18.09.
