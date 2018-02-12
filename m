From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: add more dictionaries and some documentation
Date: Mon, 12 Feb 2018 01:10:44 +0000
Message-ID: <34798.c364808996@nixpkgs.nixlore.dev>
In-Reply-To: <34798@nixpkgs.nixlore.dev>
References: <34798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34798#issuecomment-364808996
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The closest would be `aspellWithDicts`, for installing individual packages there is nothing else.

Right. But if I removed the propagation now it would break plain `systemPackages` installs.
Unless you put a check into `systemPackages` that rejects dictionaries I think the current impl is the correct one.

>> The problem with `aspellWithDicts` is that it does `--set ASPELL_CONF` which breaks the above explanation.
>
> See https://github.com/NixOS/nixpkgs/pull/34856. 

Looks ok to me, needs extensive testing.

I propose we merge this first as it is well-tested (a whole year of fermentation in SLNOS) and makes things strictly better.
You can always change the docstrings later when `aspellWithDicts` becomes awesome.
