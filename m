From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xhtml package still clash with that shipped with GHC 7.8.4
Date: Wed, 28 Jan 2015 02:57:45 +0000
Message-ID: <6012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6012
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> collision between `/nix/store/bdqq3j1bl4s6mm7cr2jmspnz9md63vkb-ghc-7.8.4/lib/ghc-7.8.4/xhtml-3000.2.1/Text/XHtml/Table.hi` and
> `/nix/store/c8p9y30f11d444qfsvl04w45s99m284h-haskell-xhtml-ghc7.8.4-3000.2.1-shared/lib/ghc-7.8.4/xhtml-3000.2.1/Text/XHtml/Table.hi` at 
> /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 72.

As of 5e7501cd41ebe17f32c8867f01d1b77f349d17eb building the `gitit` package.

In a previously sent pull request #5060 which was closed mentioning the problem was on GHC side, I mentioned the same issue and was redirected to https://ghc.haskell.org/trac/ghc/ticket/8919. In a
second reading, I found that it may be nix which it at fault. Indeed, from the last post by @slyfox, 
it would seem that

> ghc's xhtml is already a private lib

and that

> I see a problem in one single case: if you install haskell libs in ghc's private subdir.
> I'd strongly suggest against that practice and pick any other random dir out there.

ghc's private directory being `lib/ghc-7.8.4/xhtml-3000.2.1` infix, it seem that nix is indeed
installing its haskell packages in ghc's private directory which, it would seem to me
is why we have this problem in the first place.

@slyfox also mentionned that

>  On gentoo we just install external haskell libs in other location:
> `/usr/lib64/xhtml-3000.2.1/ghc-7.8.2/libHSxhtml-3000.2.1-ghc7.8.2.so`

which would correspond to someting like `lib/xhtml-3000.2.1/ghc-7.8.4` infix
for nix.

Shouldn't nix avoid as well installing its haskell packages in ghc's private dir
so as to avoid further problems. It is clear to me from the ghc ticket that
this is to be avoided.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6012
