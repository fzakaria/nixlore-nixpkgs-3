From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix doesn't work with musl-native
Date: Tue, 17 Jul 2018 13:49:08 +0000
Message-ID: <43665.c405588467@nixpkgs.nixlore.dev>
In-Reply-To: <43665@nixpkgs.nixlore.dev>
References: <43665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43665#issuecomment-405588467
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From IRC:

> dtz> nh2: I think I just never got that far previously--other nixpkgs references to using glibcLocales w/haskell on musl are conditional but this isn't
> dtz> nh2: yeah so in generic-builder we do this: https://github.com/NixOS/nixpkgs/blob/e73a01f3e969c71a1dc02d3251beff04caddcad2/pkgs/development/haskell-modules/generic-builder.nix#L446
> nh2> comments must have been a bit out of fashion when `LOCALE_ARCHIVE` was added to `haskellSrc2nix` to fix ... something?
> dtz> nh2: well it probably helps w/glibc! But IIRC musl has some other locale thing that I'm not even sure took off? MUSL_LOCPATH
> nh2> dtz: I found the commit that added it: https://github.com/NixOS/nixpkgs/commit/69cda1a7c0fa7e0b11eb3648373389f8e06a68d9
> nh2> it apparently fixed https://github.com/NixOS/nixpkgs/issues/5904

So I suspect that this is very related to some other thing I'm working on in GHC & co: That many Haskell build tools break when you don't force the encoding: https://github.com/commercialhaskell/stack/issues/3988

> {^_^}> [nixpkgs] @dtzWill opened pull request #43666 → haskell-modules: only include glibc locales when using glibc
> dtz> nh2: well musl is utf8 by default :3 lol
