From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Sat, 11 Feb 2017 11:16:04 +0000
Message-ID: <22637.c279137502@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-279137502
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking changes make me nervous, but I'm not satisfied with how this is configured either.

An alternative solution would be to ignore the current implementation and come up with a new NixOS friendly format for cjdns, then create a new configurator tool. Cjdns is actually only configured using the admin RPC socket, and a helper process is translating the JSON configuration to RPC calls.

There is a Go library that could do this with some updates https://github.com/fc00/go-cjdns, otherwise there is JS, but I hate to encourage that sort of thing.
