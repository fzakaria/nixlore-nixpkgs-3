From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add erlang modules
Date: Sun, 13 Dec 2015 08:04:31 +0000
Message-ID: <11651.c164236631@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651#issuecomment-164236631
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `rebar3` bootstrap script is not hermetic as I thought:
```
===> Fetching rebar3_hex ({pkg,<<"rebar3_hex">>,<<"1.11.0">>})
===> Successfully downloaded https://s3.amazonaws.com/s3.hex.pm/tarballs/rebar3_hex-1.11.0.tar
===> Downloaded package, caching at ./.cache/rebar3/hex/default/packages/rebar3_hex-1.11.0.tar
```
I will work on making sure it doesn't fetch anything.
