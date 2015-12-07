From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Mon, 07 Dec 2015 12:00:04 +0000
Message-ID: <11484.c162504043@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-162504043
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you've reminded me is that I didn't think about other types of
> cycles which might hang `nix-instantiate` with current implementation.
> I need to check this.

On that point, I had been thinking better than I though I was. `listDfs` ignores cycles, so current implementation `toposort`s cycles as if they start from arbitrary node.

AFAIK, it doesn't break anything that is not already broken in user's `configuration.nix`, but I can make it into an evaluation error. Should I?
