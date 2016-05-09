From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: change source url
Date: Mon, 09 May 2016 18:20:52 +0000
Message-ID: <15327.c217945902@nixpkgs.nixlore.dev>
In-Reply-To: <15327@nixpkgs.nixlore.dev>
References: <15327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15327#issuecomment-217945902
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I just mean that we have an existing abstraction that combines `fetchzip` with GitHub archive URLs called `fetchFromGitHub`. The reason we use `fetchzip` instead of `fetchurl` is that the former hashes the _contents_ of the tarball rather than the tarball itself, and GitHub (appears to) generate those `https://github.com/mitmproxy/mitmproxy/archive/blah` URLs periodically in a cache. Every time the cache gets flushed, GitHub will generate the tarball again, but it'll (sometimes?) have a different hash, even though the contents are identical. `fetchFromGitHub` deals with that nonsense for you.

Basically, I think `fetchurl` from `https://github.com/X/Y/archive/` is almost always going to fail after a while, unless GitHub changes their tarball generation code.
