From: "k32" <k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Suggestion] State of the Erlang ecosystem in NixOS
Date: Tue, 19 Feb 2019 22:56:31 +0000
Message-ID: <53834.c465345623@nixpkgs.nixlore.dev>
In-Reply-To: <53834@nixpkgs.nixlore.dev>
References: <53834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53834#issuecomment-465345623
X-GitHub-Login: k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to consider development in nix-shell as a common use case. I think of rebar wrapper mostly as a mean to package an existing release and I don't expect that a significant number of developers will use it "ab initio". Main problem with unpacking a package to `_build` is that rebar3 may consider build directory dirty, so it will attempt to sync hex registry, which will fail. It was a big problem with the previous version of rebar wrapper. So we'll get back to bootstrap scripts manipulating contents`~/.cache` and what not, and it's something I wouldn't touch with a 10 foot pole.
While checkouts directory is a documented way of telling rebar3 that dependencies are local. So this solution is simpler and therefore more reliable.
