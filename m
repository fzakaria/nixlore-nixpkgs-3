From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.{or,and} -> lib.{bor,band}
Date: Wed, 03 May 2017 09:53:34 +0000
Message-ID: <25475.c298868140@nixpkgs.nixlore.dev>
In-Reply-To: <25475@nixpkgs.nixlore.dev>
References: <25475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25475#issuecomment-298868140
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reasons are [here](https://github.com/NixOS/nix/blob/master/src/libexpr/parser.y#L358-L361) and [here](https://github.com/NixOS/nix/blob/master/src/libexpr/parser.y#L486) − and the fact that external tools such as hnix do not treat this corner case.

I agree that `band` and `bor` are ugly (maybe `land` and `lor` are better, this is what is used eg. in latex), but given that each one seems to be used only at one place in nixpkgs, their definition can be inlined in the worst case, which solves the naming problem.

And using `lib.or` don't really solve the problem, as it still requires the same hacks in the parser.
