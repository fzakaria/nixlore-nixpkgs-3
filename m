From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sat, 30 Dec 2017 10:19:39 +0000
Message-ID: <33057.c354538492@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-354538492
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately this cripples filtering in `nix-env -qa`

That's unfortunate, indeed.

> TL; DR: my conclusion there was to put the checks on the point when the `name` attribute is evaluated, as that's one of the few that `nix-env` does touch.

Unfortunately, #32424 will still be broken by forcing checks on `name` access.

> BTW, changing `nix-env` would be cleaner

I see no other way then, to be honest.
