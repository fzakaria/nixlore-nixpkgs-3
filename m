From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Sat, 21 Jul 2018 13:29:34 +0000
Message-ID: <43825.c406796822@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406796822
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked around a bit:

- Slashes in `-l` arguments (like `-lfoo/bar`) are already unportable; `ld.gold` does not support them. I'm not really sure how popular `ld.gold` actually is, however.
- Apparently, it's possible to skip the `lib` prefix with a syntax like `gcc -l:foo.a`. I have never heard of that syntax, and it's not even documented on `gcc` manpage, you have to look in `ld` manpage. And this syntax isn't supported by `lld.ld` on Darwin.
- However with `ld.lld` on Darwin, using an `.o` suffix like `-lfoo.o` will search for a file named `foo.o`. I can't make enough sense of the binutils code to see if it happens with `ld.bfd` or `ld.gold` on Darwin... Which one does macOS use nowadays anyway? And what does Nixpkgs use there?

So, I guess there still could be a theoretical problem with this, but it would have to be quite unconventional code. I guess it's worth giving a try. I pushed an attempt at: https://github.com/dezgeg/nixpkgs/tree/binutils-lflags
