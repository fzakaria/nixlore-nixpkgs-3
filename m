From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-ghc: fix darwin issue
Date: Thu, 21 Jul 2016 12:17:06 +0000
Message-ID: <17145.c234236514@nixpkgs.nixlore.dev>
In-Reply-To: <17145@nixpkgs.nixlore.dev>
References: <17145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17145#issuecomment-234236514
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti and @LnL7, The semi-colons are there to separate the commands from each other. If the OS is darwin the command will look like:

``` bash
configureFlags+=" --extra-lib-dirs=$p/lib"; export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH:$p/lib;
```

It has therefore nothing to do with configureFlags, and therefor do not violate that assumption (but maybe some other).

The reason why I do this is to interfere as little with non darwin users. The result of those runs will look like this:

``` bash
configureFlags+=" --extra-lib-dirs=$p/lib"
```

Which should not change the hash of the build script, so that we do not force non darwin users to recompile all of their libraries.
