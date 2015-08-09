From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC is too big
Date: Sun, 09 Aug 2015 13:42:09 +0000
Message-ID: <8390.c129188753@nixpkgs.nixlore.dev>
In-Reply-To: <8390@nixpkgs.nixlore.dev>
References: <8390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8390#issuecomment-129188753
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, some Haskell projects like `pandoc` and `git-annex` have a crazy number of build inputs. When linked dynamically, these programs require several dozen shared libraries. That works fine in principle, but those dependencies make the programs start up really slowly because the dyn-linking process is so expensive (see https://github.com/NixOS/nixpkgs/issues/4239, for example). In these cases, we disable dynamic linking to get rid of all those Haskell dependencies. This means, of course, that all Haskell libraries need to have *.a versions around for static linking to succeed. Another advantage of statically linked Haskell binaries is that they don't depend on `ghc`at run-time any more! So, basically, there are good reasons why both static and dynamic versions of those libraries need to exist.

Now, splitting GHC's run-time libraries into a separate output sounds like a good idea at first glance, but it won't accomplish much because `lib` makes up 94% of the total size of the GHC store path. To make headway here, you'd really have to have an output path per library.
