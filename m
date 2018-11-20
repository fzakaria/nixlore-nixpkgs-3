From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc bootstrap binary: 8.2.1 -> 8.2.2
Date: Tue, 20 Nov 2018 00:12:02 +0000
Message-ID: <50808.c440088728@nixpkgs.nixlore.dev>
In-Reply-To: <50808@nixpkgs.nixlore.dev>
References: <50808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50808#issuecomment-440088728
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this impacts users of GHC 8.2, 8.4, and 8.6 equally: all of them need the GHC 8.2-binary bootstrap compiler when building from src.  

Without this, any build of any GHC fails (almost) immediately with this error, since the bootstrap compiler is unable to create package databases on NFS:

    '/nix/store/7j7kci9f1h73pjcmy1vf2f7b60251npk-ghc-8.2.1-binary/lib/ghc-8.2.1/bin/ghc-pkg'
    exited with an error:
    ghc-pkg: Couldn't open database
    /nix/store/7j7kci9f1h73pjcmy1vf2f7b60251npk-ghc-8.2.1-binary/lib/ghc-8.2.1/package.conf.d
    for modification: {handle:
    /nix/store/7j7kci9f1h73pjcmy1vf2f7b60251npk-ghc-8.2.1-binary/lib/ghc-8.2.1/package.conf.d/package.cache.lock}:
    hLock: invalid argument (Bad file descriptor)
    make[1]: *** [ghc.mk:993: install_packages] Error 1
    make: *** [Makefile:51: install] Error 2

I verified that the `ghc 8.2.2` binary does not have this problem.
