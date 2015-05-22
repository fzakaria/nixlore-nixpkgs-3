From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Set default system include flags for non-gcc c++ on Linux
Date: Fri, 22 May 2015 10:18:17 +0000
Message-ID: <6688.c104609440@nixpkgs.nixlore.dev>
In-Reply-To: <6688@nixpkgs.nixlore.dev>
References: <6688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6688#issuecomment-104609440
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke ccache-links-wrapper - how could such breakage have been overlooked?
The generated line is:

``` bash
NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE ${NIX_CXXSTDLIB_COMPILE--isystem  -isystem /x86_64-unknown-linux-gnu}"
```
