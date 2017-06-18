From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Sun, 18 Jun 2017 21:18:29 +0000
Message-ID: <26668.c309303583@nixpkgs.nixlore.dev>
In-Reply-To: <26668@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#issuecomment-309303583
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq I think it does provides some parts of what you want:
- `beam.packages.erlangRXX.buildHex` makes it easy to build a package from Hex;
- `beam.packages.erlangRXX` contains many packages from Hex (although this list is very outdated as you know).

There is no nice mechanism to do `beam.packages.erlang.override` to actually inject new packages into this package set, but it is probably not hard to add.

@LnL7 @ankhers @ericbmerritt This PR is ready to be reviewed.
