From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert libs to a fixed-point
Date: Mon, 31 Jul 2017 11:28:48 +0000
Message-ID: <27797.c319041456@nixpkgs.nixlore.dev>
In-Reply-To: <27797@nixpkgs.nixlore.dev>
References: <27797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27797#issuecomment-319041456
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a function shouldn't be available from outside, isn't it better to put it inside of a let?

An example is `lib.strings.fixedWidthString` has every right to exist and be usable externally, but has no business being hoisted up to `lib.fixedWidthString`. This is the spirit of

>  !!! don't include everything at top-level; perhaps only the most
> commonly used functions. 

but the reality is that comment is impossible to accomplish with the current structure.
