From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Sat, 11 Feb 2017 16:01:03 +0000
Message-ID: <22637.c279155258@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-279155258
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaking changes make me nervous

That is a valid concern.  However:

> There is a Go library that could do this with some updates
> https://github.com/fc00/go-cjdns, otherwise there is JS, but I hate to
> encourage that sort of thing.

the first thing the suggested library says is:

   IMPORTANT: go-cjdns was recently restructured and has probably broken
   any programs that were using it. Sorry about that, but it's for the
   best, I promise. The code is much better organized now and will
   continue to be improved.

Is it not a concern with this additional external dependency?

> An alternative solution would be to ignore the current implementation
> and come up with a new NixOS friendly format for cjdns, then create a
> new configurator tool.  Cjdns is actually only configured using the
> admin RPC socket, and a helper process is translating the JSON
> configuration to RPC calls.

This seems out of scope for nixpkgs.  cjdns is configurable via a config
file, which can be easily created by nixpkgs module and no external
dependencies are needed in this case.

> and come up with a new NixOS friendly format for cjdns

In what way is the current implementation insufficient, except lacking
more options?
