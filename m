From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Sat, 08 Feb 2020 12:03:41 +0000
Message-ID: <79469.c583730495@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-583730495
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the solution here is to write:
`phpEnv.myval = "\"true\"";`. I'm not inclined to add a bunch of `if` statements in the logic, but instead add some examples and maybe a link upstream explaining.

What do you think about that? It seems to cover most use cases keeping the module code very simple, has flexibility, and just requires better documentation from us to cover edge cases.
