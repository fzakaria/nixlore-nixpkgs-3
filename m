From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update default Haskell compiler to GHC 7.8.3 (and other stuff)
Date: Sat, 12 Jul 2014 09:41:12 +0000
Message-ID: <3232.c48806984@nixpkgs.nixlore.dev>
In-Reply-To: <3232@nixpkgs.nixlore.dev>
References: <3232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3232#issuecomment-48806984
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another weirdness: `hdevtools`, built using `ghc-7.8.3`, is somehow trying to use the `7.6.3` package database now, causing all kinds of things to break:
```
ghc783:[johnw@hermes:~/src/simple-conduit/Conduit/Simple]$ hdevtools check -g -v -g -v Core.hs
<no location info>:
    Using binary package database: /nix/store/rvqmcq9bcr3y47khs0k2vkwn0p4h3m5q-ghc-7.6.3/lib/ghc-7.6.3/package.conf.d/package.cache
```
